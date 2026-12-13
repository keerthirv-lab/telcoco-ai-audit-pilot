# D-2 Summary of Test Results – Full Population

| | |
|---|---|
| **Workpaper ref** | D-2 |
| **Engagement** | TelcoCo Billing Credits & Adjustments Audit, Q3 2026 (IA-2026-CC-01) |
| **Objective** | Test the operating effectiveness of credit controls and identify policy exceptions across all Q3 2026 credits |
| **Population** | 5,074 credits, $229,608.28 (no sampling); data reliability established in C-1 |
| **Procedure** | SQL tests T01–T13 run in BigQuery (notebook `notebook/01_run_all_audit_tests.ipynb`, run 2026-12-07); test design in D-1; selected exceptions reperformed in D-3 |
| **Detail** | D-2a [07_test_results_all.xlsx](07_test_results_all.xlsx); raw output `outputs/sql_results/` |
| **Prepared by / date** | Keerthana Veeramreddy, 2026-12-07 |
| **Reviewed by / date** | Engagement lead (simulated), 2026-12-13; review notes in A-5 |

*Fictional data, created for an audit training project.*

## 1. Exception tests
| Test | Control / risk (A-4) | Criteria | Exceptions | $ amount | Result |
|---|---|---|---|---|---|
| T01 | C2 Over-limit approval | POL §3.5–3.6 | 15 credits | $7,554.81 | Exceptions noted |
| T02 | R3 Split credits (no control) | POL §3.7 | 7 groups (20 credits) | $2,651.36 | Exceptions noted |
| T03 | C3 / R5 Related-party credits | POL §3.3 | 12 credits | $2,394.19 | Exceptions noted |
| T04 | C4 / R6 Credits on closed accounts | POL §3.4 | 10 credits | $444.03 | Exceptions noted |
| T05 | C1 Reason code required | POL §3.1 | 20 credits | $641.53 | Exceptions noted |
| T06 | C6 Re-issued at a higher amount than the original | POL §3.9 | 6 credits | $2,030.86 | Exceptions noted |
| T07 | C5 GOODWILL credit without a ticket | POL §3.2 | 116 credits | $19,867.63 | Exceptions noted |
| T09 | C7 Credits after rep termination (access removal) | POL §4 | 9 credits | $399.64 | Exceptions noted |
| T10 | R4 Self-approval (segregation of duties) | POL §3.6 | 7 credits | $6,346.19 | Exceptions noted |
| T11 | C8 System approval limit above policy maximum (user access) | POL §3.5 | 3 reps (R023 L1 at $1,000; R007 L2 at $500; R041 L1 at $250) | — | Exceptions noted |
| T12 | C9a Auto-approval outside the $50 cap or below threshold in effect | POL §3.8 | 8 credits | $585.80 | Exceptions noted |
| T12b | C10 Impact of the unapproved threshold change: auto-approved with score ≥ 0.70 and < 0.80, 2026-08-20 to 2026-09-17 | POL §3.8 | 193 credits | $4,891.75 | Exceptions noted |
| T13 | C10 Threshold change without ticket or approver | POL §3.8 | 1 change (MC002, 2026-08-20) | — | Exception noted |

**Total flagged:** 174 unique credits, **$31,111.65 (13.5% of credit dollars)**. One credit can fail more than one test, so test totals are not additive. T12b and T13 are reported separately as model change-management impact.

## 2. Analytical procedures (risk indicators, not exceptions)
| Test | Purpose | Result | Follow-up |
|---|---|---|---|
| T08a | Rep total credits vs. median of all reps (flag > 3× median) | R045: 223 credits, $22,876.49, 7.0× the median | Inquire with management; outlier, not an exception by itself |
| T08b | Benford's Law: first digit of credit amounts | Digit 1 26.2% vs 30.1% expected; digit 2 20.8% vs 17.6% | Noted for information; no individual exceptions identified |
| T12c | Auto-approval rate by region (outcome monitoring / possible bias) | 21.3%–22.7% across 4 regions | No indication of regional bias |

## 3. Data validation
V1–V5 agreed without exception; see C-1.

## 4. Conclusion
Exceptions were noted in every exception test in Section 1. They show either that the related control did not operate effectively (C1, C2, C5–C10) or that no effective control exists (design gaps R3, R4, R5, R6 per A-4). Exceptions were validated by reperformance against source data (D-3: 6 of 6 confirmed). Significant exceptions are reported in F-2. Tests of how these credits are recorded in the general ledger (F01–F07) are in D-5. Results are not findings until validated, and ratings are agreed with the engagement lead.

**Preparer:** Keerthana Veeramreddy  **Reviewer:** Engagement lead (simulated), see A-5
