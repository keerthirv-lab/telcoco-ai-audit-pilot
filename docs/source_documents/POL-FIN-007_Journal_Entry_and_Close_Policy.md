# POL-FIN-007 Journal Entry and Period-Close Policy (Customer Credits)

| | |
|---|---|
| **Document** | POL-FIN-007, version 2.0 |
| **Owner** | Controller, TelcoCo Finance |
| **Approved by** | Chief Financial Officer |
| **Effective date** | 2026-01-01 |
| **Next review** | 2027-01-01 |
| **Applies to** | All entries to accounts 1200, 2150 and 4910, and the month-end close |

*Fictional client document, provided to Internal Audit for engagement IA-2026-CC-01 (workpaper B-10).*

## 1. Purpose
To make sure customer credits are recorded in the general ledger (GL) completely, accurately, in the correct period and in the correct account, and that manual journal entries are authorized and supported.

## 2. Accounts
| Account | Name | Use |
|---|---|---|
| 1200 | Accounts Receivable – Customers | Reduced by every credit posted to a customer bill |
| 2150 | Accrued Customer Credits | Month-end estimate of credits approved but not yet posted by billing |
| 4910 | Customer Credits & Adjustments (contra-revenue) | Every customer credit, shown as a reduction of service revenue |
| 6250 | Marketing & Promotions Expense | Advertising and promotional spend paid to third parties. Not for customer bill credits |

## 3. Policy
**3.1 Classification.** All credits to customer bills, including promotional adjustments (PROMO_ADJ), goodwill and outage credits, are recorded in 4910 as a reduction of revenue. Credits on a customer's bill are consideration payable to a customer (ASC 606-10-32-25) and must not be recorded as marketing or other operating expense.

**3.2 Period.** Credits are recorded in the accounting period in which they are issued in the billing system (credit date).

**3.3 Billing interface and reconciliation.** The billing system sends one batch per day to the GL (debit 4910, credit 1200) for the net credits of that day. The GL Accountant reconciles interface postings to the billing subledger every month, by day, before the period is closed. The Accounting Manager reviews and signs the reconciliation. Differences over $1,000 are investigated and corrected before close.

**3.4 Manual journal entries – approval.** Every manual entry is approved in the ERP before posting by a person other than the preparer. Approval limits:

| Approver | May approve entries up to |
|---|---|
| Accounting Manager | $10,000 |
| Controller | $250,000 |
| Chief Financial Officer | No limit; approves all entries prepared by the Controller |

GL Accountants and Senior Accountants may prepare entries but may not approve them.

**3.5 Support.** Every manual entry has a support reference (calculation, ticket or reconciliation) attached in the ERP. A description such as "true-up" or "adjustment" alone is not support.

**3.6 Period close.** A period is closed on the date in the close calendar. No entry may be posted to a closed period unless the period is formally reopened with approval of the Controller and the CFO, and a reopen ticket is logged.

**3.7 Accruals.** Month-end credit accruals to 2150 are set to auto-reverse on the first day of the next period, so the credits are not counted twice when billing posts them.

**3.8 Review of journal entries.** The Accounting Manager reviews a monthly listing of all manual entries to 4910 and 2150 for unusual items.

## 4. Document control
| Version | Date | Change | Approved by |
|---|---|---|---|
| 1.0 | 2024-01-01 | First issue | CFO |
| 2.0 | 2026-01-01 | Added 3.1 classification of promotional adjustments and 3.7 auto-reversal | CFO |
