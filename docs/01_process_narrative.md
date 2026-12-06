# Process Narrative – Billing Credits & Adjustments (TelcoCo, fictional)

**Process owner:** Director, Customer Care Operations
**Systems:** Billing system (credit entry and approval workflow); auto-approval model; HR system (rep status)
**Period under review:** 2026-07-01 to 2026-09-30 (Q3)

## 1. Purpose
Customer care reps issue credits and adjustments to customer bills to fix billing errors, compensate for service outages, process device returns, apply missed promotions and give goodwill credits.

## 2. Process steps
1. **Request:** A customer contacts care. The rep opens a customer ticket and reviews the account.
2. **Credit entry:** The rep enters the credit in the billing system with an amount, a reason code (BILLING_ERROR, OUTAGE, DEVICE_RETURN, PROMO_ADJ, GOODWILL), the ticket ID and a free-text justification.
3. **Auto-approval model:** For small credits, an automated model scores the request. The model auto-approves the credit only if the amount is **≤ $50** and the model score is **at or above the approved threshold** (0.80 normally). All other credits follow manual approval.
4. **Manual approval:**
   - A rep may approve a credit up to their own system **approval limit**.
   - Above the limit, a **different supervisor (job level L3/L4)** must approve before the credit posts.
5. **Corrections:** Wrong credits are reversed (REVERSAL) and, if needed, re-issued with a link to the original credit.
6. **Posting:** Approved credits post to the customer's next bill.

## 3. Access and system administration
- Billing system approval limits are set by IT based on the rep's job level. The policy maximums are L1 $100, L2 $250, L3 $500 and L4 $1,000.
- When a rep leaves, HR notifies IT to remove billing system access.
- Changes to the auto-approval model threshold require a **change ticket** and an **approver**.

## 4. Monitoring and reporting
- Supervisors receive a monthly report of credits issued by their team.
- Finance reviews total monthly credits against budget.

## 5. Policy requirements
- Every credit must have a reason code.
- GOODWILL credits must reference a customer ticket.
- Reps must not issue credits to their own or related accounts.
- Credits must not be issued on closed accounts.
