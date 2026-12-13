# B-4 Walkthrough Workpaper WT-01 – Billing Credits & Adjustments

| | |
|---|---|
| **Workpaper ref** | B-4 (walkthrough WT-01) |
| **Engagement** | TelcoCo Billing Credits & Adjustments Audit, Q3 2026 (IA-2026-CC-01); period 2026-07-01 to 2026-09-30 |
| **Process** | Credit issuance, approval (manual and model auto-approval), access and limits, monitoring |
| **Controls covered** | C1–C11 and design gaps per A-4 ([RCM](03_RCM_and_audit_program.md)) |
| **Walkthrough date** | 2026-12-06 (video call, screen share) |
| **Attendees** | Dana Reyes, Care Operations Director (process owner); Sam Patel, Team Supervisor L3; Lee Chen, IT Access Management; Internal Audit |
| **Sources** | B-3 [meeting notes](../docs/source_documents/WT-01_Walkthrough_Transcript.md); B-1 [POL-CC-014](../docs/source_documents/POL-CC-014_Customer_Credit_Policy.md); B-2 [SOP-CC-022](../docs/source_documents/SOP-CC-022_Issuing_Credits.md) |
| **Prepared by / date** | Keerthana Veeramreddy, 2026-12-06 |
| **Reviewed by / date** | Engagement lead (simulated), 2026-12-13; review notes in A-5 |

*Fictional company and people, created for an audit training project. Evidence references W-1 to W-8 point to records in the project dataset that stand in for system screenshots.*

---

## 1. Purpose
To (a) confirm our understanding of the credit process documented in the process narrative, (b) identify the key controls and assess whether each is **designed** to address its risk, and (c) confirm that each control is **implemented** (in place) by tracing transactions end to end. Operating effectiveness across the period is tested separately (full-population tests T01–T13).

## 2. Procedures performed
| Procedure | What was done |
|---|---|
| **Inquiry** | Interviewed the process owner, a supervisor and IT Access Management. |
| **Observation** | Supervisor shared their screen while entering a credit and opening the approval queue. |
| **Inspection** | Inspected the billing records, ticket, rep profile and approval limit table for two sample transactions (W-1 to W-8). |
| **Trace (end to end)** | Followed two credits from the customer ticket through entry, approval and posting (Section 4). |

## 3. Process summary (confirmed with process owner)
1. A customer contacts Care. The rep opens a ticket and enters the credit in billing: amount, reason code, ticket ID and justification note.
2. **Credits of $50 or less** go to the auto-approval model. If the model score is at or above the threshold (0.80), the credit posts automatically.
3. **Credits above the rep's approval limit** go to an L3/L4 supervisor's queue and post only after approval. Credits at or below the limit post directly.
4. IT Access Management sets each rep's approval limit from the HR job level at hire. Access is removed when HR sends a termination notice.
5. Supervisors receive a monthly Team Credits Report. Finance compares total monthly credits to budget.

**Differences between policy (B-1), SOP (B-2) and practice (B-3):**
- The reason code is required by POL-CC-014, but the supervisor stated the system allows it to be left blank.
- GOODWILL credits require a ticket under policy, but reps skip it on busy days and the system does not stop them.
- In August 2026 the model threshold was lowered from 0.80 to 0.70 during an outage backlog, then restored in September. A change ticket may not exist.
- **SOP is outdated:** SOP-CC-022 v1.4 (2025-06-30) was written under policy v3.0 and was not updated for policy v3.1 (effective 2026-01-15). Its annual review was due 2026-06-30 and was not performed. This is the likely cause of the conflicts below.
- **L2 approval limit:** the policy says $250 (§3.5); the SOP says $200 (step 10).
- **Over-limit approver:** the policy requires a different L3/L4 whose limit covers the amount (§3.6); the SOP routes to "your supervisor's queue" with no level or limit check.
- **Threshold comparison:** the policy says the score must "meet" the threshold (≥ 0.80); the Director said "above" (> 0.80). Testing (T12) uses the policy wording.
- **Related-party credits:** the only mitigation is annual training; nothing in the system prevents them.
- **Finance budget review:** compares totals only, so it cannot detect individual improper credits.

## 4. Transactions traced

**Trace A: over-limit credit, manual approval (C2)**
| Step | Record inspected | Result | Ref |
|---|---|---|---|
| Customer request | Ticket TCK-212599, account A00582, opened 2026-07-10, Billing, "Billing error investigated and confirmed", amount approved $135.10, Resolved | Support exists | W-1 |
| Credit entry | Credit C000712, 2026-07-13, $135.10, BILLING_ERROR, ticket TCK-212599, note references the ticket | Amount, account and ticket agree to the ticket | W-2 |
| Rep limit | Rep R025 (Finley Foster), L1, system limit $100; policy max for L1 = $100 | Limit agrees to policy. Credit exceeds the limit, so approval is required. | W-3 |
| Approval | Approver R005 (Reese Moreno), L3, not the issuing rep | Approved by an independent L3 supervisor | W-4 |
| Posting | Transaction type CREDIT, account A00582 Active | Posted to an active account | W-2 |

**Trace B: model auto-approval (C9a)**
| Step | Record inspected | Result | Ref |
|---|---|---|---|
| Customer request | Ticket TCK-625935, account A00290, opened 2026-06-30, Network, "Service outage confirmed", $8.31, Resolved | Support exists | W-5 |
| Credit entry | Credit C000006, 2026-07-01, $8.31, OUTAGE, ticket TCK-625935 | Agrees to the ticket | W-6 |
| Rep status | Rep R052 (Hayden Price), L1, terminated 2026-07-31 | Credit dated before termination, so the rep was active when it was issued | W-3 |
| Model decision | Approval type auto, model score 0.82; amount ≤ $50 cap | Within the cap and above the 0.80 threshold | W-6 |
| Threshold in effect | Model configuration log: change MC001 (2026-05-12) set the threshold to 0.80 with ticket CHG-40211 and an approver | 0.80 was in effect on 2026-07-01 | W-7 |
| Approval limits table | L1 $100, L2 $250 (and higher levels) | Used for Trace A | W-8 |

**Conclusion on traces:** For both transactions the process operated as described, and C2 and C9a are **implemented**.

## 5. Control design assessment
| Control / Risk | Design assessment | Basis | Follow-up test |
|---|---|---|---|
| C1 Reason code required | **Design deficiency (potential)** | Policy requires it; supervisor stated the system allows a blank field | Inspect field configuration; T05 |
| C2 Over-limit approval | **Designed and implemented** | Queue routing observed; Trace A | T01 |
| R3 Split credits | **No control identified** | Not addressed in the walkthrough or SOP | T02 |
| R4 Self-approval | **Design gap** | Supervisor: "I don't think the system blocks that" | T10 |
| C3 / R5 Related-party credits | **Design gap**: policy and annual training only | Director: nothing in the system checks for it | T03 |
| C4 / R6 Closed accounts | **Not confirmed** | IT unsure whether the system blocks it | Obtain system configuration; T04 |
| C5 / R7 GOODWILL ticket | **Design gap**: not enforced | Supervisor: reps skip it, system does not stop them | T07 |
| C6 Reversals / re-issues | **Not covered** in the walkthrough | — | Follow-up inquiry; T06 |
| C7 Termination access removal | **Design weakness**: manual, no SLA, no automated HR feed | IT: usually 1–2 days, "a week or more" if HR is late | T09 |
| C8 Approval limits / R10 | **Design gap**: limits set at hire only; promotions depend on HR notice; no periodic review | IT inquiry | T11 |
| C9a Model auto-approval | **Designed and implemented** | Trace B | T12 |
| C10 Model threshold changes | **Potential deficiency**: August change possibly made without a ticket | Director inquiry | Obtain full change log; T13 |
| R13 Model ownership / monitoring | **Design gap**: Care Analytics built the model; no one monitors its performance | Director inquiry | Inquiry; escalate validation to model risk specialist |
| C9 Monthly supervisor review | **Design weakness**: no review sign-off; focuses on large credits; report completeness not evidenced | Supervisor inquiry | Inspect report + IPE testing |
| C11 Finance budget review | **Designed, limited precision**: totals only | Director inquiry | Inspect evidence |

## 6. Potential observations (to confirm through testing)
1. Reason code and GOODWILL ticket requirements are not system-enforced (C1, C5).
2. No system block on self-approval or credits to related accounts (R4, R5).
3. Approval limits are not reviewed periodically, and promotion updates depend on HR notice (C8).
4. Termination access removal has no timeliness standard or automated feed (C7).
5. The August 2026 model threshold change may not have gone through change management (C10).
6. The auto-approval model has no named owner and no performance monitoring (R13).
7. The monthly supervisor review leaves no evidence of being performed (C9).

## 7. Open items and resolution
| # | Request | Owner | Resolution | Status |
|---|---|---|---|---|
| 1 | Reason-code field configuration (mandatory or optional) | Lee Chen | Data shows 20 credits posted with no reason code (T05): the field is not enforced. SOP step 4 also allows a blank. | Closed |
| 2 | Whether billing blocks credits on closed accounts | Lee Chen | 10 credits posted on or after the account closed date (T04): no effective system block. | Closed |
| 3 | Q3 model configuration change log, with tickets and approvals | Care Analytics via Dana Reyes | Log obtained (3 changes). MC002 on 2026-08-20 has no ticket or approver (T13). | Closed |
| 4 | HR termination list and billing access removal dates | Lee Chen / HR | Rep status and termination dates obtained; 9 credits posted after termination (T09). | Closed |
| 5 | Q3 Team Credits Reports with evidence of review; report logic (IPE) | Sam Patel | Not provided. Supervisor review (C9) cannot be relied on. | Open: carried to F-2 |
| 6 | Reversal and re-issue procedure | Dana Reyes | Covered by SOP-CC-022 step 8 (B-2); tested by T06. | Closed |
| 7 | Model owner and any monitoring performed | Dana Reyes | Owner named in POL-CC-014 §3.8 (Manager, Care Analytics). No monitoring evidence provided (E-5). | Closed |

## 8. Confirmation of understanding
Sections 3 and 5 were emailed to Dana Reyes (process owner) on 2026-12-06 to confirm our understanding of the process. **Confirmation status:** no reply received (simulated engagement). The process understanding was corroborated by full-population testing (D-2) and the open items were resolved through testing (A-5, RN-09).

## 9. Conclusion
Our understanding of the credit process is documented above. Key controls C2 and C9a are designed and implemented. Design gaps and potential deficiencies in Section 5 are carried to the RCM and the audit program for full-population testing (T01–T13). No conclusion on operating effectiveness is drawn from this walkthrough.

**Preparer sign-off:** Keerthana Veeramreddy  **Reviewer sign-off:** Engagement lead (simulated), see A-5
