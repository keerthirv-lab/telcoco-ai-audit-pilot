-- =====================================================================
-- 00 DATA VALIDATION (Completeness & Accuracy)
-- Purpose: prove the data loaded into BigQuery is complete and accurate
-- before relying on it for audit testing (IIA evidence standards).
-- Dataset: telcoco_audit  |  Period: 2026-07-01 to 2026-09-30
-- Run each query separately; record results in outputs/data_validation.md
-- =====================================================================

-- V1. Record counts per table (compare to source file row counts)
SELECT 'credits' AS table_name, COUNT(*) AS row_count FROM telcoco_audit.credits
UNION ALL SELECT 'accounts', COUNT(*) FROM telcoco_audit.accounts
UNION ALL SELECT 'reps', COUNT(*) FROM telcoco_audit.reps
UNION ALL SELECT 'level_limits', COUNT(*) FROM telcoco_audit.level_limits
UNION ALL SELECT 'model_config_changes', COUNT(*) FROM telcoco_audit.model_config_changes;

-- V2. Control totals for credits (compare to source file totals)
SELECT
  COUNT(*)                         AS row_count,
  ROUND(SUM(amount), 2)            AS total_amount,
  MIN(credit_date)                 AS first_date,
  MAX(credit_date)                 AS last_date,
  COUNT(DISTINCT credit_id)        AS distinct_credit_ids
FROM telcoco_audit.credits;

-- V3. Duplicate credit IDs (expect 0)
SELECT credit_id, COUNT(*) AS n
FROM telcoco_audit.credits
GROUP BY credit_id
HAVING COUNT(*) > 1;

-- V4. Referential integrity: credits pointing to unknown accounts or reps (expect 0)
SELECT 'unknown_account' AS issue, COUNT(*) AS n
FROM telcoco_audit.credits c
LEFT JOIN telcoco_audit.accounts a ON c.account_id = a.account_id
WHERE a.account_id IS NULL
UNION ALL
SELECT 'unknown_rep', COUNT(*)
FROM telcoco_audit.credits c
LEFT JOIN telcoco_audit.reps r ON c.rep_id = r.rep_id
WHERE r.rep_id IS NULL;

-- V5. Credits outside the audit period (expect 0)
SELECT COUNT(*) AS out_of_period
FROM telcoco_audit.credits
WHERE credit_date < '2026-07-01' OR credit_date > '2026-09-30';
