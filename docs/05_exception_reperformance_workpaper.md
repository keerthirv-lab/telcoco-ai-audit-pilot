# D-3 Exception Reperformance

| | |
|---|---|
| **Workpaper ref** | D-3 |
| **Engagement** | TelcoCo Billing Credits & Adjustments Audit, Q3 2026 (IA-2026-CC-01) |
| **Objective** | Confirm that exceptions flagged by the SQL tests are valid by tracing each one to source data independently, without relying on query output |
| **Population** | Exceptions from full-population testing of 5,074 credits (D-2) |
| **Selection** | Judgmental: 1 exception from each of 5 high-risk tests (largest dollar amount or most direct control failure), plus the 1 suspected false positive from T02 |
| **Source data** | `data/credits.csv`, `data/reps.csv`, `data/accounts.csv`, `data/model_config_changes.csv`, opened in Excel and filtered by ID |
| **Workbook** | D-3a [outputs/05_exception_reperformance.xlsx](../outputs/05_exception_reperformance.xlsx) (Reperformance tab, with source data tabs) |
| **Prepared by / date** | Keerthana Veeramreddy, 2026-12-07 |
| **Reviewed by / date** | Engagement lead (simulated), 2026-12-13; review notes in A-5 |

## 1. Reperformance results
| # | Test | RCM ref (A-4) | Credit | Attributes traced to source | Agrees to SQL output? |
|---|---|---|---|---|---|
| 1 | T01 Over-limit, no approval | R2 / C2 | C004820 | Amount vs. rep approval limit; approver field blank; approval type manual | Yes ✓ |
| 2 | T03 Related party | R5 / C3 | C001455 | Account address/phone vs. issuing rep's address/phone | Yes ✓ |
| 3 | T09 Terminated rep | R9 / C7 | C005032 | Credit date vs. rep termination date (47 days after) | Yes ✓ |
| 4 | T10 Self-approval (SoD) | R4 (design gap, no control) | C001277 | Approver ID = rep ID | Yes ✓ |
| 5 | T12 Auto-approval outside policy | R11 / C9a | C000780 | Amount vs. $50 cap; model score vs. threshold in effect on the credit date | Yes ✓ |
| 6 | T02 Split credits (suspected false positive) | R3 (design gap, no control) | C002396, C002434 | Rep, account and date; each amount vs. limit; combined total; ticket and approver | Yes ✓ |

**Tickmark:** ✓ = traced to source data and agreed without exception.

## 2. Assessment of the suspected false positive (item 6)
Not a false positive. Each credit was under R058's $100 limit, but both were to the same customer on the same day, totaling $146.83. Neither had a ticket, the note said "supervisor said ok" with no approver recorded, and the account phone number matches the rep's (related party, also flagged by T03). The exception stands.

## 3. Conclusion
6 of 6 exceptions confirmed with no differences between source data and SQL output. **The SQL test logic is reliable for reporting.** Automated tests only flag exceptions; reperformance against source data confirms them before any exception is reported as a finding (F-2).

**Preparer:** Keerthana Veeramreddy  **Reviewer:** Engagement lead (simulated), see A-5
