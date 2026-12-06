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
