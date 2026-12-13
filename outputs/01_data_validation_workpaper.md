# C-1 Data Completeness and Accuracy (IPE)

| | |
|---|---|
| **Workpaper ref** | C-1 |
| **Engagement** | TelcoCo Billing Credits & Adjustments Audit, Q3 2026 (IA-2026-CC-01) |
| **Objective** | Confirm that the billing credit data loaded into BigQuery is complete and accurate before it is relied on for testing |
| **Source** | TelcoCo billing system extract (5 files: credits, accounts, reps, level limits, model configuration changes); period 2026-07-01 to 2026-09-30 |
| **Procedure** | Reconcile loaded data to source record counts and control totals; check duplicates, orphan records and out-of-period records |
| **Queries** | [sql/00_data_validation.sql](../sql/00_data_validation.sql); raw output in `outputs/sql_results/V1–V5.csv` |
| **Prepared by / date** | Keerthana Veeramreddy, 2026-12-06 |
| **Reviewed by / date** | Engagement lead (simulated), 2026-12-13; review notes in A-5 |

*Fictional data, created for an audit training project.*

## 1. Results
| # | Check | Expected | Result | Status |
|---|---|---|---|---|
| V1 | Row counts: credits / accounts / reps / level_limits / model_config_changes | 5,074 / 2,200 / 60 / 4 / 3 (source files) | 5,074 / 2,200 / 60 / 4 / 3 | Agreed ✓ |
| V2 | Credit control totals: rows, sum of amount, date range, distinct IDs | 5,074 rows; $229,608.28; 07-01 to 09-30 | 5,074 rows; $229,608.28; 2026-07-01 to 2026-09-30; 5,074 distinct IDs | Agreed ✓ |
| V3 | Duplicate credit IDs | 0 | 0 | No exception ✓ |
| V4 | Credits linked to unknown accounts / reps | 0 / 0 | 0 / 0 | No exception ✓ |
| V5 | Credits outside the audit period | 0 | 0 | No exception ✓ |

**Tickmark:** ✓ = agreed to source file or expected result without exception.

## 2. Real-engagement note
In a live audit, the extract would come from the billing system's credit and adjustment table, with the report parameters, run date and run-by user captured, and record counts agreed to the system. This pilot uses fictional CSV files as the source.

## 3. Conclusion
The data is complete and accurate for the audit period. It reconciles to source record counts and dollar control totals, with no duplicates, orphan records or out-of-period transactions. **The data can be relied upon for testing (D-1, D-2).**

**Preparer:** Keerthana Veeramreddy  **Reviewer:** Engagement lead (simulated), see A-5
