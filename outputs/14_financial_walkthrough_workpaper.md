# B-11 Walkthrough Workpaper – Recording Credits in the General Ledger

| | |
|---|---|
| **Workpaper ref** | B-11 |
| **Engagement** | TelcoCo Billing Credits & Adjustments Audit, Q3 2026 (IA-2026-CC-01) |
| **Objective** | Understand how billing credits are recorded in the general ledger (GL), identify the key financial controls, assess their design, and trace one transaction of each type end to end |
| **Walkthrough date** | 2026-12-11 |
| **Attendees** | Jamie Whitcomb, Accounting Manager (process owner, Finance); Toby Ellison, GL Accountant; Keerthana Veeramreddy, Internal Audit |
| **Sources** | Meeting notes; POL-FIN-007 (B-10); GL extract and trial balance (C-3) |
| **Prepared by / date** | Keerthana Veeramreddy, 2026-12-12 |
| **Reviewed by / date** | Engagement lead (simulated), 2026-12-13; review notes in A-5 |

*Fictional company, people and data, created for an audit training project.*

## 1. Process as confirmed in the walkthrough
1. **Daily interface.** Each night the billing system sends one batch of the day's net credits to the ERP. The ERP posts it automatically: debit 4910 Customer Credits & Adjustments, credit 1200 Accounts Receivable. The batch date is stored on the entry.
2. **Interface errors.** If a batch fails, the billing team re-sends it. The ERP does not check whether a batch date has already been posted.
3. **Month-end accrual.** On the last day of the month, the GL Accountant accrues credits that were approved but not yet posted (debit 4910, credit 2150), set to auto-reverse on day 1 of the next month.
4. **Monthly reconciliation.** The GL Accountant compares 4910 interface postings with the billing system's **monthly credit summary report**, and the Accounting Manager signs it.
5. **Manual entries.** Entries are keyed in the ERP and routed to an approver chosen by the preparer. The ERP does not apply the policy approval limits, and it does not stop a user from approving their own entry.
6. **Close.** The period is closed on the date in the close calendar. The Accounting Manager reviews the manual entry listing on close day.

## 2. Key controls and design assessment
| Control ID | Control | Type | Design assessment | Basis |
|---|---|---|---|---|
| FC1 | Interface posts each daily batch to the GL once, for the subledger total | Automated, preventive | **Gap:** no duplicate-batch check and no alert for a missing batch | Walkthrough step 2 |
| FC2 | Monthly subledger-to-GL reconciliation, reviewed by the Accounting Manager | Manual, detective | **Gap:** the report used for the reconciliation is built from the batches the interface **sent**, not from the credit table, so a missing or duplicate batch appears on both sides and the reconciliation still balances (IPE not independent) | Inspected July and August reconciliations: both show zero difference. September prepared but not reviewed before close |
| FC3 | Manual entries approved by an authorized person other than the preparer | Manual, preventive | **Gap:** the ERP does not enforce approval limits or block self-approval. The Senior Accountant role has ERP approver access, which the policy does not allow (access issue) | Walkthrough step 5; ERP role listing (ITGC) |
| FC4 | Closed periods are locked; reopening needs Controller and CFO approval | Automated, preventive | **Gap:** users with the Controller role can post to a closed period without reopening it | GL Accountant confirmed during the walkthrough; tested in F03 |
| FC5 | Credit accruals are set to auto-reverse | Manual, preventive | **Partly designed:** relies on the preparer ticking the auto-reverse flag. No reconciliation of 2150 at month end | Walkthrough step 3 |
| FC6 | Monthly review of manual entries to 4910 and 2150 | Manual, detective | **Gap:** the listing is run on close day, so entries posted after close are never reviewed. Entries prepared by the Controller are reviewed by the Accounting Manager, who reports to the Controller | Walkthrough step 6 |

## 3. Transactions traced end to end
| # | Transaction | Traced from → to | Result |
|---|---|---|---|
| 1 | Interface batch for 2026-07-15 | Billing credits for 2026-07-15 (63 credits, $2,693.83) → JE-00015 posted 2026-07-16, period 2026-07, debit 4910 $2,693.83 | Agreed. Posted once, correct amount and period |
| 2 | September credit accrual | Accrual calculation ACR-0926 ($4,100.00 outage credits approved, not posted) → JE-00096, prepared by GL Accountant, approved by Accounting Manager → auto-reversal JE-00099 on 2026-10-01 | Agreed. Support attached, approval within the $10,000 limit, reversed on day 1 |

## 4. Open items for testing
| # | Item | Test |
|---|---|---|
| 1 | Missing or duplicate interface batches not detected by FC2 | F01 daily reconciliation against the credit table |
| 2 | Month-end batches posted to the following period | F02 cut-off |
| 3 | Manual entries without an authorized, independent approver or support, or posted after close | F03, F04 |
| 4 | Customer credits recorded outside 4910 | F05 classification |
| 5 | Accruals not reversed | F06 accrual roll-forward |

## 5. Conclusion
The process is understood and was confirmed with the process owner. Two transactions were traced without exception. Five of six key financial controls have design gaps. The most significant are FC2 (the reconciliation uses a report that cannot detect interface errors) and FC3/FC4 (the ERP does not enforce approval or period-close rules). Testing in D-5 is designed to measure the effect of these gaps on the GL.

**Preparer:** Keerthana Veeramreddy  **Reviewer:** Engagement lead (simulated), see A-5
