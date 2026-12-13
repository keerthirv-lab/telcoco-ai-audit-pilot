# A-1 Preliminary Process Narrative – Billing Credits & Adjustments

| | |
|---|---|
| **Workpaper ref** | A-1 |
| **Engagement** | TelcoCo Billing Credits & Adjustments Audit, Q3 2026 (IA-2026-CC-01) |
| **Process owner** | Dana Reyes, Director, Customer Care Operations |
| **Systems** | Billing system (credit entry and approval workflow); Credit Auto-Approval Model; HR system (employee status) |
| **Audit period** | 2026-07-01 to 2026-09-30 |
| **Purpose** | Document management's description of the process to support risk assessment and planning (A-4) |
| **Source** | Planning discussion with the process owner; to be confirmed in the walkthrough (B-4) |
| **Prepared by / date** | Keerthana Veeramreddy, 2026-12-06 |
| **Reviewed by / date** | Engagement lead (simulated), 2026-12-13; review notes in A-5 |

*Fictional company and data, created for an audit training project.*

## 1. Process objective
Customer Care representatives issue credits and adjustments to customer bills to correct billing errors, compensate for service outages, process device returns, apply missed promotions and grant goodwill credits.

## 2. Process steps
1. **Request:** The customer contacts Customer Care. The representative opens a customer ticket and reviews the account.
2. **Credit entry:** The representative enters the credit in the billing system with an amount, a reason code (BILLING_ERROR, OUTAGE, DEVICE_RETURN, PROMO_ADJ or GOODWILL), the ticket ID and a free-text justification.
3. **Auto-approval:** For low-value credits, the auto-approval model scores the request. The model approves the credit only if the amount is **$50 or less** and the model score is **at or above the approved threshold** (normally 0.80). All other credits follow manual approval.
4. **Manual approval:**
   - A representative may approve a credit up to their own system **approval limit**.
   - Above that limit, a **different supervisor at job level L3 or L4** must approve the credit before it posts.
5. **Corrections:** Incorrect credits are reversed (REVERSAL) and, where needed, re-issued with a reference to the original credit.
6. **Posting:** Approved credits post to the customer's next bill.

## 3. Access and system administration
- IT sets billing system approval limits based on the representative's job level. Policy maximums: L1 $100, L2 $250, L3 $500, L4 $1,000.
- When a representative leaves, HR notifies IT to remove billing system access.
- Changes to the auto-approval model threshold require a **change ticket** and an **approver**.

## 4. Monitoring and reporting
- Supervisors receive a monthly report of the credits issued by their team.
- Finance reviews total monthly credits against budget.

## 5. Policy requirements (per management)
- Every credit must have a reason code.
- GOODWILL credits must reference a customer ticket.
- Representatives must not issue credits to their own or related accounts.
- Credits must not be issued on closed accounts.

## 6. Conclusion
This narrative reflects management's description and has not yet been verified. Statements not supported by policy or observation are carried to the RCM (A-4) as **ASSUMPTION** items and confirmed or corrected in the walkthrough (B-4).

**Preparer:** Keerthana Veeramreddy  **Reviewer:** Engagement lead (simulated), see A-5
