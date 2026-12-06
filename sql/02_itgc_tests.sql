-- =====================================================================
-- 02 ITGC TESTS – Access controls over the billing system
-- =====================================================================

-- T09. Credits issued AFTER the rep's termination date (access not removed timely)
-- Note: credits ON the termination date are excluded (rep may have worked that day).
SELECT c.credit_id, c.rep_id, r.termination_date, c.credit_date,
       DATE_DIFF(c.credit_date, r.termination_date, DAY) AS days_after_termination, c.amount
FROM telcoco_audit.credits c
JOIN telcoco_audit.reps r ON c.rep_id = r.rep_id
WHERE r.termination_date IS NOT NULL
  AND c.credit_date > r.termination_date
ORDER BY days_after_termination DESC;

-- T10. Self-approval: rep approved their own credit (SoD, POL 3.6)
SELECT c.credit_id, c.rep_id, c.approver_id, c.credit_date, c.amount
FROM telcoco_audit.credits c
WHERE c.approver_id = c.rep_id
ORDER BY c.amount DESC;

-- T11. Excessive access (UAR): system approval limit above policy max for job level (POL 3.5)
SELECT r.rep_id, r.job_level, r.approval_limit AS system_limit,
       l.max_allowed_approval_limit AS policy_max,
       r.approval_limit - l.max_allowed_approval_limit AS excess, r.status
FROM telcoco_audit.reps r
JOIN telcoco_audit.level_limits l ON r.job_level = l.job_level
WHERE r.approval_limit > l.max_allowed_approval_limit
ORDER BY excess DESC;
