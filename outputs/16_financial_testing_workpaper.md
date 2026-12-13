# D-5 Financial Audit Testing – Recording of Credits in the General Ledger

| | |
|---|---|
| **Workpaper ref** | D-5 (detailed results: D-5a, [`16_financial_test_results.xlsx`](16_financial_test_results.xlsx)) |
| **Engagement** | TelcoCo Billing Credits & Adjustments Audit, Q3 2026 (IA-2026-CC-01) |
| **Objective** | Determine whether Q3 customer credits are recorded in the general ledger **completely, accurately, in the correct period and in the correct account**, and whether manual journal entries to the credit accounts are **authorized and supported** |
| **Assertions** | Completeness, accuracy, cut-off, classification; authorization of journal entries (management override) |
| **Population** | Billing subledger: 5,074 credits, $229,608.28 (C-1). GL extract: 110 entries, 220 lines (C-3). Full population, no sampling |
| **Criteria** | POL-FIN-007 Journal Entry and Period-Close Policy (B-10); ASC 606-10-32-25 for classification of credits to customers |
| **Procedure** | Tests F01–F07 in [sql/04_financial_tests.sql](../sql/04_financial_tests.sql), run with [`analysis/run_financial_tests.py`](../analysis/run_financial_tests.py) on 2026-12-12; raw output in `outputs/financial/` |
| **Prepared by / date** | Keerthana Veeramreddy, 2026-12-12 (queries drafted with AI assistance; logic reviewed and every exception traced to source by the auditor) |
| **Reviewed by / date** | Engagement lead (simulated), 2026-12-13; review notes in A-5 |

*Fictional company and data, created for an audit training project.*

## 1. Results by test
| Test | Assertion / control | Procedure | Result | Exceptions |
|---|---|---|---|---|
| F01 | Completeness, accuracy / FC1, FC2 | Reconcile billing credits to interface postings to 4910, **by day**, for all 92 days | 90 days agree. 2 exceptions | Batch **2026-07-22** never posted (51 credits, **$3,348.49**). Batch **2026-08-14** posted twice (JE-00045, JE-00046; **$2,861.32** duplicated) |
| F02 | Cut-off / FC4 | Interface batches for Q3 credit dates posted to a later period | 2 exceptions | Batches 2026-09-29 and 2026-09-30 (JE-00097, JE-00098) posted to **October**: **$5,434.77** of Q3 credits missing from Q3 |
| F03 | Authorization / FC3, FC4 | Every manual entry: independent approver, approver limit, support, posting after close | 7 manual entries tested. 2 exceptions | **JE-00110** $15,000 "Q3 credit true-up": prepared **and approved by the Controller**, **no support**, posted 2026-10-10 to September, which **closed 2026-10-06** and was not reopened. **JE-00064** $12,400 accrual approved by the **Senior Accountant**, who has no approval authority (over $10,000 needs the Controller) |
| F04 | Management override (fraud risk) | Score every manual entry on 6 risk indicators; follow up on 2 or more | 1 entry selected | **JE-00110** scored **6 of 6**: round amount, Saturday posting, after close, prepared by Controller, vague description, no support |
| F05 | Classification / policy 3.1 | Credits moved out of 4910 to a non-revenue account | 1 exception | **JE-00101** moved **$27,786.15** of promotional credits (the full Q3 PROMO_ADJ total) from 4910 to 6250 Marketing expense. Approved by the Controller; support is an email only. Policy 3.1 and ASC 606 require these credits to reduce revenue |
| F06 | Accuracy / FC5 | Accruals to 2150 with no reversal | 1 exception | **JE-00030** July accrual **$3,200.00** set without auto-reverse and never reversed. The same credits posted through billing in August, so they are **counted twice** |
| F07 | Analytical review | 4910 by month: GL vs. subledger | Differences every month | July –$148.49; August +$15,261.32; September –$56,520.92. All explained by F01–F06 and the valid accruals (section 3) |

## 2. Exceptions traced to source (reperformance)
| Exception | Traced to | Confirmed |
|---|---|---|
| F01 missing batch 2026-07-22 | 51 credits dated 2026-07-22 in `credits.csv` ($3,348.49); no GL line with batch date 2026-07-22 in any period, including October | Yes |
| F01 duplicate batch 2026-08-14 | JE-00045 (posted 08-15) and JE-00046 (posted 08-16, "re-run after interface timeout"), both $2,861.32, same batch date | Yes |
| F02 cut-off | JE-00097/JE-00098: batch dates 09-29 and 09-30, period 2026-10. Agreed to subledger day totals $3,120.40 and $2,314.37 | Yes |
| F03 / F04 JE-00110 | Preparer F004 = approver F004 (Controller, `gl_users.csv`); support field blank; close calendar shows 2026-09 closed 10-06, `reopened = N`; 2026-10-10 is a Saturday | Yes |
| F03 JE-00064 | Approver F002 = Senior Accountant, approval limit $0 under policy 3.4. Accrual support ACR-0826 attached and reversed by JE-00066 on 09-01, so there is **no misstatement**; this is a control exception only | Yes |
| F05 JE-00101 | $27,786.15 agrees exactly to the Q3 total of PROMO_ADJ credits in the subledger (619 credits). Credits are bill credits to customers, not third-party marketing spend | Yes |
| F06 JE-00030 | Auto-reverse flag = N; no entry with `reversal_of = JE-00030`; 2150 has a **debit** balance of $7,700.00 at 2026-09-30, which is not possible for an accrued liability | Yes |

## 3. Summary of misstatements – account 4910 Customer Credits & Adjustments, Q3 2026
| | Amount |
|---|---|
| Billing subledger, Q3 net credits (C-1) | $229,608.28 |
| Add: valid September accrual, reversed 2026-10-01 (JE-00096, traced in B-11) | $4,100.00 |
| **Correct Q3 balance of 4910** | **$233,708.28** |
| **Recorded Q3 balance of 4910 (trial balance, C-3)** | **$188,200.19** |
| **Difference: credits understated** | **–$45,508.09** |

| # | Item | Effect on 4910 | Effect on operating income |
|---|---|---|---|
| 1 | Missing interface batch 2026-07-22 (F01) | –$3,348.49 | Overstated $3,348.49 |
| 2 | Duplicate interface batch 2026-08-14 (F01) | +$2,861.32 | Understated $2,861.32 |
| 3 | Cut-off: 2026-09-29/30 batches in October (F02) | –$5,434.77 | Overstated $5,434.77 |
| 4 | July accrual not reversed (F06) | +$3,200.00 | Understated $3,200.00 |
| 5 | Unsupported top-side entry JE-00110 (F03, F04) | –$15,000.00 | Overstated $15,000.00 |
| 6 | Promotional credits reclassified to marketing expense (F05) | –$27,786.15 | None (revenue and expense both overstated) |
| | **Total** | **–$45,508.09** | **Overstated $17,721.94** |

**Effect on the financial statements (Q3):**
- **Net revenue overstated by $45,508.09.** $27,786.15 is a classification error: marketing expense is overstated by the same amount.
- **Operating income overstated by $17,721.94.**
- **Balance sheet:** Accounts Receivable overstated by $5,921.94 (items 1–3), and Accrued Customer Credits understated by $11,800.00 (2150 shows a $7,700.00 debit; it should be a $4,100.00 credit).
- Every item is above the $1,000 investigation threshold in POL-FIN-007 section 3.3, and none was found by Finance's reconciliation or review.

## 4. Root cause (from walkthrough B-11)
| Exceptions | Cause |
|---|---|
| Items 1–2 | The interface has no duplicate or missing-batch check (FC1), and the monthly reconciliation uses a report built from the batches sent, so it agrees with the GL even when a batch is missing or duplicated (FC2) |
| Item 3 | Month-end batches posted on 10-01 took the posting-date period; the September reconciliation was not reviewed before close |
| Item 4 | The auto-reverse flag is set manually and 2150 is not reconciled (FC5) |
| Item 5 and JE-00064 | The ERP does not enforce approval limits, independent approval or the period lock for the Controller role (FC3, FC4). Manual entries after close are never reviewed (FC6) |
| Item 6 | Approved by the Controller against policy 3.1. The business reason is not documented |

## 5. Escalation
JE-00110 has every indicator of management override (F04, 6 of 6) and was prepared and approved by the Controller, who owns the control framework under test. In line with the IIA Global Internal Audit Standards, it was **escalated to the Chief Audit Executive on 2026-12-12 before any discussion with the Controller.** The CAE decides on reporting to the Audit Committee and on sharing it with the external auditor (C-2). The item is reported as a control exception. No conclusion on intent is drawn.

## 6. Conclusion
Q3 credits are **not** recorded completely and accurately in the GL. Net revenue is overstated by **$45,508.09** and operating income by **$17,721.94**. Five of six key financial controls (FC1–FC6) have design gaps that let errors pass undetected. Reported as **Observations 5 and 6** in F-2 and tracked as ISS-09 and ISS-10 in G-1. The amounts above are proposed corrections for Finance, not audit adjustments.

**Preparer:** Keerthana Veeramreddy  **Reviewer:** Engagement lead (simulated), see A-5
