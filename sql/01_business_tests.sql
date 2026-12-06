-- =====================================================================
-- 01 BUSINESS TESTS – Billing Credits & Adjustments
-- Dataset: telcoco_audit  |  Population: all 5,074 credits (no sampling)
-- Run each test separately. Record count + total $ in outputs/02_test_results.md
-- =====================================================================

-- T01. Over-limit credits with no supervisor approval
-- Criteria: credits above the rep's approval limit need a different L3/L4 approver.
SELECT c.credit_id, c.rep_id, r.approval_limit, c.amount, c.approval_type, c.approver_id
FROM telcoco_audit.credits c
JOIN telcoco_audit.reps r ON c.rep_id = r.rep_id
WHERE c.transaction_type = 'CREDIT'
  AND c.approval_type = 'manual'   -- v2: auto-approved credits are tested in T12 (model control)
  AND c.amount > r.approval_limit
  AND (c.approver_id IS NULL OR c.approver_id = '')
ORDER BY c.amount DESC;
-- Result v1 (without approval_type filter): 17 rows. Review found 2 were AUTO-approved
-- (C004409 $155.30, C002444 $112.38): model approved > $50 cap -> moved to T12.
-- Result v2: 15 manual over-limit credits with no approver.

-- T02. Split credits: same rep + same account + same day, 2 or more credits,
-- each under the rep's limit but together above it (avoiding approval)
SELECT c.rep_id, c.account_id, c.credit_date, r.approval_limit,
       COUNT(*) AS num_credits, ROUND(SUM(c.amount), 2) AS combined_amount,
       STRING_AGG(c.credit_id, ', ') AS credit_ids
FROM telcoco_audit.credits c
JOIN telcoco_audit.reps r ON c.rep_id = r.rep_id
WHERE c.transaction_type = 'CREDIT'
  AND c.amount <= r.approval_limit
GROUP BY c.rep_id, c.account_id, c.credit_date, r.approval_limit
HAVING COUNT(*) >= 2 AND SUM(c.amount) > r.approval_limit
ORDER BY combined_amount DESC;

-- T03. Related-party credits: account address or phone matches the issuing rep
SELECT c.credit_id, c.rep_id, c.account_id, c.amount,
       a.address AS account_address, r.address AS rep_address,
       a.phone AS account_phone, r.phone AS rep_phone
FROM telcoco_audit.credits c
JOIN telcoco_audit.reps r ON c.rep_id = r.rep_id
JOIN telcoco_audit.accounts a ON c.account_id = a.account_id
WHERE a.address = r.address OR a.phone = r.phone
ORDER BY c.rep_id;

-- T04. Credits issued on or after the account's closed date
SELECT c.credit_id, c.account_id, a.status, a.closed_date, c.credit_date, c.amount
FROM telcoco_audit.credits c
JOIN telcoco_audit.accounts a ON c.account_id = a.account_id
WHERE a.status = 'Closed'
  AND c.credit_date >= a.closed_date
ORDER BY c.credit_date;

-- T05. Credits with no reason code (policy POL 3.1)
SELECT c.credit_id, c.rep_id, c.account_id, c.credit_date, c.amount, c.justification_text
FROM telcoco_audit.credits c
WHERE c.reason_code IS NULL OR TRIM(c.reason_code) = ''
ORDER BY c.amount DESC;

-- T06. Reversed and re-issued at a HIGHER amount than the original (POL 3.9)
SELECT re.credit_id AS reissue_id, re.original_credit_id, re.rep_id, re.account_id,
       o.amount AS original_amount, re.amount AS reissue_amount,
       ROUND(re.amount - o.amount, 2) AS increase
FROM telcoco_audit.credits re
JOIN telcoco_audit.credits o ON re.original_credit_id = o.credit_id
WHERE re.transaction_type = 'CREDIT'
  AND re.amount > o.amount
ORDER BY increase DESC;

-- T07. GOODWILL credits with no customer ticket (POL 3.2)
SELECT c.credit_id, c.rep_id, c.account_id, c.credit_date, c.amount, c.justification_text
FROM telcoco_audit.credits c
WHERE c.reason_code = 'GOODWILL'
  AND (c.ticket_id IS NULL OR TRIM(c.ticket_id) = '')
ORDER BY c.amount DESC;

-- T08a. Rep outliers: total credits vs. median of all reps (flag > 3x median)
WITH rep_totals AS (
  SELECT rep_id, COUNT(*) AS num_credits, ROUND(SUM(amount), 2) AS total_amount
  FROM telcoco_audit.credits
  WHERE transaction_type = 'CREDIT'
  GROUP BY rep_id
),
med AS (SELECT APPROX_QUANTILES(total_amount, 2)[OFFSET(1)] AS median_total FROM rep_totals)
SELECT t.rep_id, t.num_credits, t.total_amount, m.median_total,
       ROUND(t.total_amount / m.median_total, 1) AS times_median
FROM rep_totals t CROSS JOIN med m
WHERE t.total_amount > 3 * m.median_total
ORDER BY times_median DESC;

-- T08b. Benford's Law: first-digit distribution of credit amounts vs. expected
WITH d AS (
  SELECT CAST(SUBSTR(REGEXP_REPLACE(CAST(amount AS STRING), r'^[0.]+', ''), 1, 1) AS INT64) AS first_digit
  FROM telcoco_audit.credits
  WHERE transaction_type = 'CREDIT' AND amount >= 1
)
SELECT first_digit, COUNT(*) AS actual_count,
       ROUND(COUNT(*) / SUM(COUNT(*)) OVER (), 3) AS actual_pct,
       ROUND(LOG10(1 + 1 / first_digit), 3) AS benford_pct
FROM d
GROUP BY first_digit
ORDER BY first_digit;
