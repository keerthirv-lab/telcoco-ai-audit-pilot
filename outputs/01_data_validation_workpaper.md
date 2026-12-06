# Workpaper 01 – Data Completeness & Accuracy

**Objective:** Confirm the billing credit data loaded into BigQuery is complete and accurate before relying on it for audit testing.
**Source:** Fictional TelcoCo billing system extract (5 CSV files), period 2026-07-01 to 2026-09-30.
**Queries:** [`sql/00_data_validation.sql`](../sql/00_data_validation.sql)
**Performed:** 2026-12-06

| # | Check | Expected | Result | Status |
|---|---|---|---|---|
| V1 | Row counts: credits / accounts / reps / level_limits / model_config_changes | 5,074 / 2,200 / 60 / 4 / 3 (source files) | 5,074 / 2,200 / 60 / 4 / 3 | Pass |
| V2 | Credit control totals: rows, sum(amount), date range, distinct IDs | 5,074 rows; $229,608.28; 07-01 to 09-30 | 5,074 rows; $229,608.28; 2026-07-01 to 2026-09-30; 5,074 distinct IDs | Pass |
| V3 | Duplicate credit IDs | 0 | 0 | Pass |
| V4 | Credits linked to unknown accounts / reps | 0 / 0 | 0 / 0 | Pass |
| V5 | Credits outside audit period | 0 | 0 | Pass |

**Conclusion:** The data is complete and accurate for the audit period. It was reconciled to source record counts and dollar control totals, and it has no duplicates, orphan records or out-of-period transactions. The data can be relied upon for testing.
