# B-9 Process Flow with Control Points – Billing Credits & Adjustments

| | |
|---|---|
| **Workpaper ref** | B-9 |
| **Engagement** | TelcoCo Billing Credits & Adjustments Audit, Q3 2026 (IA-2026-CC-01) |
| **Purpose** | Document the credit process flow as performed, showing where each key control and design gap sits |
| **Sources** | B-1 policy, B-2 SOP, B-3 meeting notes; confirmed in walkthrough B-4. Financial recording steps (F1–F4): B-10 policy, B-11 walkthrough |
| **Prepared by / date** | Keerthana Veeramreddy, 2026-12-06; financial recording steps added 2026-12-12 |
| **Reviewed by / date** | Engagement lead (simulated), 2026-12-13; review notes in A-5 |

**Legend:** **C#** = key control (A-4 RCM). **GAP** = design gap (no control or control not enforced).

## 1. Flowchart

```mermaid
flowchart TD
    A[Customer contacts Care] --> B[Rep opens ticket and reviews account]
    B --> C[Rep enters credit: amount, reason code, ticket ID, note]
    C -->|C1 reason code - GAP: not enforced<br/>C5 GOODWILL ticket - GAP: not enforced| D{Amount <= $50?}
    D -->|Yes| E{Model score >= threshold?<br/>C9a}
    E -->|Yes| P[Credit posts to next bill]
    E -->|No| F{Amount <= rep limit?}
    D -->|No| F
    F -->|Yes| P
    F -->|No| G[Routed to supervisor queue<br/>C2 approval - GAP: self-approval not blocked]
    G --> P
    P --> M1[Monthly Team Credits Report<br/>C9 supervisor review - no sign-off evidence]
    P --> M2[Monthly Finance budget review<br/>C11 - totals only]
    P --> GL1[Nightly interface batch to GL<br/>Dr 4910 / Cr 1200<br/>FC1 - GAP: no duplicate or missing-batch check]
    GL1 --> GL2[Month-end accrual and close<br/>FC4 period lock, FC5 auto-reverse - GAPS]
    GL3[Manual journal entries<br/>FC3 approval - GAP: not enforced by ERP] --> GL2
    GL2 --> GL4[Monthly subledger-to-GL reconciliation<br/>FC2 - GAP: uses interface report]
    subgraph Access and system administration
        H1[HR job level at hire] --> H2[IT sets approval limit<br/>C8 - GAP: no periodic review]
        H3[HR termination notice] --> H4[IT removes access<br/>C7 - manual, no SLA]
        H5[Care Analytics changes model threshold] --> H6[Change ticket and approval<br/>C10 - bypassed in August]
    end
```

## 2. Process steps and control points
| Step | Activity | Performed by | System | Control / gap | Evidence |
|---|---|---|---|---|---|
| 1 | Customer contacts Care; ticket opened | Care Rep (L1/L2) | Ticketing tool | — | Ticket record |
| 2 | Credit entered: amount, reason code, ticket ID, note | Care Rep | Billing system | **C1** reason code; **C5** GOODWILL ticket. **GAP:** neither is system-enforced | Credit record |
| 3 | Credits of $50 or less scored by model; auto-approved if score ≥ threshold | System | Auto-approval model | **C9a** automated control | Model score, approval type |
| 4 | Credits within the rep's limit post directly | System | Billing system | Rep limit per **C8** | Credit record |
| 5 | Credits above the limit routed for approval | Supervisor (L3/L4) | Billing system | **C2**. **GAP:** self-approval not blocked (R4); no split-credit control (R3) | Approver ID |
| 6 | Credit posts to the customer's next bill | System | Billing system | — | Bill |
| 7 | Incorrect credits reversed and re-issued with a link | Care Rep | Billing system | **C6** | Original credit ID |
| 8 | Monthly team credit report reviewed | Team Supervisor | Report email | **C9**: no sign-off evidence | Not provided (B-4 item 5) |
| 9 | Monthly credits compared with budget | Finance | Finance reporting | **C11**: totals only | Budget report |
| F1 | Nightly batch of the day's credits posts to the GL (Dr 4910, Cr 1200) | System | Billing interface / ERP | **FC1**. **GAP:** no duplicate or missing-batch check | Batch ID on the entry |
| F2 | Month-end accrual of approved credits not yet posted; manual entries keyed and approved | GL Accountant; approver | ERP | **FC3**, **FC5**. **GAP:** ERP does not enforce limits or block self-approval; auto-reverse set by hand | Entry, support reference |
| F3 | Period closed on the calendar date | Accounting Manager | ERP | **FC4**. **GAP:** Controller role can post after close | Close calendar |
| F4 | Interface postings reconciled to billing; manual entries reviewed | GL Accountant; Accounting Manager | Excel, ERP report | **FC2**, **FC6**. **GAP:** reconciliation uses a report built from batches sent; review run on close day | Signed reconciliation |
| A1 | Approval limit set from HR job level | IT Access Management | Billing admin | **C8**. **GAP:** no periodic review | Limit table |
| A2 | Access removed on termination notice | IT Access Management | Billing admin | **C7**: manual, no SLA | Termination list |
| A3 | Model threshold change ticketed and approved | Care Analytics / IT Change Mgmt | Model configuration | **C10**: bypassed for MC002 | Change log |

## 3. Conclusion
The flow agrees with the walkthrough (B-4). Control points and design gaps are carried to the RCM (A-4) and tested in D-2 (credits) and D-5 (general ledger).

**Preparer:** Keerthana Veeramreddy  **Reviewer:** Engagement lead (simulated), see A-5
