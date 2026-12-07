# Workpaper 05 – Exception Reperformance

**Purpose:** Confirm that exceptions flagged by the automated SQL tests are real, by tracing each one back to the source data independently (not trusting the query output).
**Population tested:** 100% of credits (5,074) by SQL – see `outputs/07_test_results_summary.md`.
**Selection:** 1 exception from 5 high-risk tests (largest $ or most direct control failure) + the 1 suspected false positive from T02.
**Source files:** `data/credits.csv`, `data/reps.csv`, `data/accounts.csv`, `data/model_config_changes.csv` (open in Excel, filter by ID).
**Prepared by:** Keerthana Veeramreddy | **Date:** 2026-12-07

## Reperformance

Completed in Excel: `outputs/05_exception_reperformance.xlsx` (Reperformance tab; source data tabs included).

| # | Test | Item | Confirmed? |
|---|---|---|---|
| 1 | T01 Over-limit, no approval | C004820 | Yes |
| 2 | T03 Related party | C001455 | Yes |
| 3 | T09 Terminated rep | C005032 | Yes |
| 4 | T10 Self-approval (SoD) | C001277 | Yes |
| 5 | T12 Auto-approval outside policy | C000780 | Yes |
| 6 | T02 Split credits (initially suspected false positive) | C002396, C002434 | Yes |

## Conclusion

- Items 1–5: all confirmed; source data agrees to SQL output, no differences.
- Item 6: not a false positive. Each credit was under R058's $100 limit, but same customer, same day, combined $146.83 > $100, no ticket, "supervisor said ok" with no approver recorded, and the account phone matches the rep (related party, also in T03).
- Overall: SQL test logic reliable for reporting (6/6 confirmed).

## Why this matters
Automated tests (bot or SQL) only **flag**. The auditor reperforms a selection against source data to confirm the query logic is correct before any exception becomes a finding, and documents why any suspected false positive is cleared or kept.
