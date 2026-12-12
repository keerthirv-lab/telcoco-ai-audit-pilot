-- =====================================================================
-- 04 FINANCIAL AUDIT TESTS – Recording of credits in the general ledger
-- Dataset: telcoco_audit  |  Tables: credits (billing subledger), gl_journal_entries,
--          gl_trial_balance, gl_users, gl_period_close
-- Account 4910 = Customer Credits & Adjustments (contra-revenue)
-- Criteria: POL-FIN-007 Journal Entry & Period-Close Policy (workpaper B-10)
-- Population: every GL line in the extract (postings 2026-07-01 to 2026-10-10), no sampling
-- =====================================================================

-- V6. GL data reliability: every journal entry balances (debits = credits)
SELECT je_id, ROUND(SUM(debit), 2) AS total_debit, ROUND(SUM(credit), 2) AS total_credit
FROM telcoco_audit.gl_journal_entries
GROUP BY je_id
HAVING ROUND(SUM(debit) - SUM(credit), 2) <> 0;
-- Expected: 0 rows.

-- V7. GL data reliability: trial balance agrees to GL detail (activity and roll-forward)
WITH act AS (
  SELECT period, account, ROUND(SUM(debit - credit), 2) AS gl_activity
  FROM telcoco_audit.gl_journal_entries
  GROUP BY period, account
)
SELECT tb.period, tb.account, tb.period_activity, COALESCE(act.gl_activity, 0) AS gl_activity,
       ROUND(tb.period_activity - COALESCE(act.gl_activity, 0), 2) AS activity_difference,
       ROUND(tb.opening_balance + tb.period_activity - tb.ending_balance, 2) AS rollforward_difference
FROM telcoco_audit.gl_trial_balance tb
LEFT JOIN act ON act.period = tb.period AND act.account = tb.account
WHERE ROUND(tb.period_activity - COALESCE(act.gl_activity, 0), 2) <> 0
   OR ROUND(tb.opening_balance + tb.period_activity - tb.ending_balance, 2) <> 0;
-- Expected: 0 rows.

-- V8. GL data reliability: journal entry numbers are continuous (no gaps, so no entries were removed)
SELECT MIN(n) AS first_je, MAX(n) AS last_je, COUNT(*) AS je_count,
       MAX(n) - MIN(n) + 1 - COUNT(*) AS missing_numbers
FROM (SELECT DISTINCT CAST(SUBSTR(je_id, 4) AS INT64) AS n FROM telcoco_audit.gl_journal_entries) s;
-- Expected: missing_numbers = 0.

-- F01. Daily reconciliation: billing subledger credits vs. interface postings to 4910
-- Criteria: POL-FIN-007 s.3.3 – every daily billing batch posts to the GL once, for the subledger total.
WITH sub AS (
  SELECT credit_date AS batch_date, ROUND(SUM(amount), 2) AS subledger_amount, COUNT(*) AS credits
  FROM telcoco_audit.credits
  GROUP BY credit_date
),
gl AS (
  SELECT batch_date, ROUND(SUM(debit), 2) AS gl_amount, COUNT(DISTINCT je_id) AS gl_batches,
         STRING_AGG(DISTINCT je_id, ', ') AS je_ids
  FROM telcoco_audit.gl_journal_entries
  WHERE source = 'BILLING_INTERFACE' AND account = 4910
  GROUP BY batch_date
)
SELECT COALESCE(sub.batch_date, gl.batch_date) AS batch_date, sub.credits, sub.subledger_amount,
       COALESCE(gl.gl_amount, 0) AS gl_amount, COALESCE(gl.gl_batches, 0) AS gl_batches, gl.je_ids,
       ROUND(COALESCE(gl.gl_amount, 0) - COALESCE(sub.subledger_amount, 0), 2) AS amount
FROM sub
FULL OUTER JOIN gl ON gl.batch_date = sub.batch_date
WHERE COALESCE(sub.batch_date, gl.batch_date) <= DATE '2026-09-30'
  AND (sub.batch_date IS NULL OR gl.batch_date IS NULL OR gl.gl_batches <> 1
       OR ROUND(COALESCE(gl.gl_amount, 0) - sub.subledger_amount, 2) <> 0)
ORDER BY batch_date;
-- amount = GL minus subledger (+ = credits overstated in the GL, - = understated).

-- F02. Cut-off: Q3 billing batches posted to a later accounting period
-- Criteria: POL-FIN-007 s.3.2 – credits are recorded in the period the credit was issued.
SELECT je_id, batch_date, posting_date, period AS posted_period,
       SUBSTR(CAST(batch_date AS STRING), 1, 7) AS correct_period, ROUND(debit, 2) AS amount
FROM telcoco_audit.gl_journal_entries
WHERE source = 'BILLING_INTERFACE' AND account = 4910
  AND batch_date <= DATE '2026-09-30'
  AND period <> SUBSTR(CAST(batch_date AS STRING), 1, 7)
ORDER BY batch_date;

-- F03. Manual journal entries: authorization, support and period-close exceptions
-- Criteria: POL-FIN-007 s.3.4–3.6 – preparer and approver are different people, the approver's
-- limit covers the amount, every entry has support, and nothing posts to a closed period unless reopened.
WITH je AS (
  SELECT je_id, MIN(posting_date) AS posting_date, MIN(period) AS period, MIN(description) AS description,
         MIN(entry_type) AS entry_type, MIN(preparer_id) AS preparer_id, MIN(approver_id) AS approver_id,
         MIN(support_ref) AS support_ref, ROUND(SUM(debit), 2) AS amount,
         STRING_AGG(DISTINCT CAST(account AS STRING), '/') AS accounts
  FROM telcoco_audit.gl_journal_entries
  WHERE source = 'MANUAL'
  GROUP BY je_id
)
SELECT je.je_id, je.posting_date, je.period, je.entry_type, je.accounts, je.description, je.amount,
       je.preparer_id, je.approver_id, u.title AS approver_title, u.je_approval_limit,
       pc.close_date AS period_close_date,
       je.approver_id IS NULL OR je.approver_id = '' AS no_approver,
       je.preparer_id = je.approver_id AS self_approved,
       COALESCE(u.je_approval_limit, 0) < je.amount AS above_approver_limit,
       je.support_ref IS NULL OR je.support_ref = '' AS no_support,
       je.posting_date > pc.close_date AND pc.reopened = 'N' AS posted_after_close
FROM je
LEFT JOIN telcoco_audit.gl_users u ON u.user_id = je.approver_id
LEFT JOIN telcoco_audit.gl_period_close pc ON pc.period = je.period
WHERE je.approver_id IS NULL OR je.approver_id = ''
   OR je.preparer_id = je.approver_id
   OR COALESCE(u.je_approval_limit, 0) < je.amount
   OR je.support_ref IS NULL OR je.support_ref = ''
   OR (je.posting_date > pc.close_date AND pc.reopened = 'N')
ORDER BY je.amount DESC;

-- F04. Journal entry risk analytics (fraud risk / management override indicators)
-- One point each: round amount (multiple of $1,000), weekend posting, posted after period close,
-- prepared by Controller or CFO, vague description (true-up / adjust / plug / misc), no support.
-- Entries with 2 or more points are selected for follow-up.
WITH je AS (
  SELECT je_id, MIN(posting_date) AS posting_date, MIN(period) AS period, MIN(description) AS description,
         MIN(preparer_id) AS preparer_id, MIN(support_ref) AS support_ref, ROUND(SUM(debit), 2) AS amount
  FROM telcoco_audit.gl_journal_entries
  WHERE source = 'MANUAL'
  GROUP BY je_id
),
scored AS (
  SELECT je.*, u.title AS preparer_title,
         CASE WHEN MOD(CAST(ROUND(je.amount * 100) AS INT64), 100000) = 0 THEN 1 ELSE 0 END AS round_amount,
         CASE WHEN EXTRACT(DAYOFWEEK FROM je.posting_date) IN (1, 7) THEN 1 ELSE 0 END AS weekend,
         CASE WHEN je.posting_date > pc.close_date THEN 1 ELSE 0 END AS after_close,
         CASE WHEN u.title IN ('Controller', 'Chief Financial Officer') THEN 1 ELSE 0 END AS senior_preparer,
         CASE WHEN REGEXP_CONTAINS(LOWER(je.description), r'true-up|adjust|plug|misc') THEN 1 ELSE 0 END AS vague_description,
         CASE WHEN je.support_ref IS NULL OR je.support_ref = '' THEN 1 ELSE 0 END AS no_support
  FROM je
  LEFT JOIN telcoco_audit.gl_users u ON u.user_id = je.preparer_id
  LEFT JOIN telcoco_audit.gl_period_close pc ON pc.period = je.period
)
SELECT je_id, posting_date, period, description, preparer_id, preparer_title, amount,
       round_amount, weekend, after_close, senior_preparer, vague_description, no_support,
       round_amount + weekend + after_close + senior_preparer + vague_description + no_support AS risk_score
FROM scored
WHERE round_amount + weekend + after_close + senior_preparer + vague_description + no_support >= 2
ORDER BY risk_score DESC, amount DESC;

-- F05. Classification: credits moved out of contra-revenue (4910) to a non-revenue account
-- Criteria: POL-FIN-007 s.3.1 – all customer credits, including promotional adjustments, are
-- recorded in 4910 as a reduction of revenue (ASC 606: consideration payable to a customer).
SELECT g.je_id, g.posting_date, g.period, g.description, o.account AS offset_account,
       ROUND(g.credit, 2) AS amount, g.preparer_id, g.approver_id, g.support_ref
FROM telcoco_audit.gl_journal_entries g
JOIN telcoco_audit.gl_journal_entries o ON o.je_id = g.je_id AND o.line_no <> g.line_no
WHERE g.account = 4910 AND g.credit > 0
  AND o.account NOT IN (1200, 2150)
ORDER BY amount DESC;

-- F06. Accrual roll-forward: accruals to 2150 that were never reversed
-- Criteria: POL-FIN-007 s.3.7 – credit accruals are set to reverse on the first day of the next period.
SELECT a.je_id, a.posting_date, a.period, a.description, a.auto_reverse,
       ROUND(a.credit, 2) AS amount, r.je_id AS reversal_je
FROM telcoco_audit.gl_journal_entries a
LEFT JOIN telcoco_audit.gl_journal_entries r
  ON r.reversal_of = a.je_id AND r.account = 2150
WHERE a.entry_type = 'ACCRUAL' AND a.account = 2150
  AND r.je_id IS NULL
ORDER BY a.posting_date;

-- F07. Account analysis: 4910 GL activity vs. billing subledger by month (flux)
WITH sub AS (
  SELECT SUBSTR(CAST(credit_date AS STRING), 1, 7) AS period, ROUND(SUM(amount), 2) AS subledger_amount
  FROM telcoco_audit.credits
  GROUP BY 1
),
gl AS (
  SELECT period,
         ROUND(SUM(CASE WHEN source = 'BILLING_INTERFACE' THEN debit - credit ELSE 0 END), 2) AS gl_interface,
         ROUND(SUM(CASE WHEN source <> 'BILLING_INTERFACE' THEN debit - credit ELSE 0 END), 2) AS gl_manual_and_reversals,
         ROUND(SUM(debit - credit), 2) AS gl_total
  FROM telcoco_audit.gl_journal_entries
  WHERE account = 4910
  GROUP BY period
)
SELECT sub.period, sub.subledger_amount, gl.gl_interface, gl.gl_manual_and_reversals, gl.gl_total,
       ROUND(gl.gl_total - sub.subledger_amount, 2) AS amount
FROM sub
JOIN gl ON gl.period = sub.period
ORDER BY sub.period;
-- amount = GL total minus subledger. Differences are explained in workpaper D-5.
