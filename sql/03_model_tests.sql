-- =====================================================================
-- 03 AUTOMATED DECISION-MAKING TESTS – Credit auto-approval model
-- Rule (POL 3.8): auto-approve only if amount <= $50 AND score >= threshold.
-- =====================================================================

-- T12. Auto-approved credits outside policy: above $50 cap, or score below the
-- threshold IN EFFECT on the credit date (from the configuration change log)
WITH thresholds AS (
  SELECT change_date AS start_date,
         LEAD(change_date) OVER (ORDER BY change_date) AS end_date,
         new_threshold, auto_amount_cap, change_id
  FROM telcoco_audit.model_config_changes
)
SELECT c.credit_id, c.rep_id, c.credit_date, c.amount, c.model_score,
       t.new_threshold AS threshold_in_effect, t.auto_amount_cap, t.change_id,
       CASE WHEN c.amount > t.auto_amount_cap THEN 'Above $ cap' ELSE 'Score below threshold' END AS breach
FROM telcoco_audit.credits c
JOIN thresholds t
  ON c.credit_date >= t.start_date AND (t.end_date IS NULL OR c.credit_date < t.end_date)
WHERE c.approval_type = 'auto'
  AND (c.amount > t.auto_amount_cap OR c.model_score < t.new_threshold)
ORDER BY c.credit_date;

-- T12b. Impact of the UNAPPROVED threshold change: credits auto-approved with a score
-- between the unapproved threshold and the approved 0.80, while the change was in effect
SELECT COUNT(*) AS credits_approved_only_due_to_change, ROUND(SUM(c.amount), 2) AS amount
FROM telcoco_audit.credits c
WHERE c.approval_type = 'auto'
  AND c.amount <= 50
  AND c.model_score < 0.80
  AND c.model_score >= 0.70
  AND c.credit_date >= '2026-08-20' AND c.credit_date < '2026-09-18';

-- T12c. Auto-approval rate by region (outcome monitoring / possible bias)
SELECT r.region, COUNT(*) AS credits,
       COUNTIF(c.approval_type = 'auto') AS auto_approved,
       ROUND(COUNTIF(c.approval_type = 'auto') / COUNT(*), 3) AS auto_rate
FROM telcoco_audit.credits c
JOIN telcoco_audit.reps r ON c.rep_id = r.rep_id
WHERE c.transaction_type = 'CREDIT'
GROUP BY r.region
ORDER BY auto_rate DESC;

-- T13. Threshold changes without a change ticket or approver (change management)
-- Starts from the CONFIGURATION LOG (complete population), not from tickets.
SELECT change_id, change_date, old_threshold, new_threshold, ticket_id, approver_id
FROM telcoco_audit.model_config_changes
WHERE ticket_id IS NULL OR TRIM(ticket_id) = ''
   OR approver_id IS NULL OR TRIM(approver_id) = ''
ORDER BY change_date;
