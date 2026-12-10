# G-1 Issue Tracker – Management Action Plans, Validation and Closure

| | |
|---|---|
| **Workpaper ref** | G-1 |
| **Engagement** | TelcoCo Billing Credits & Adjustments Audit, Q3 2026 (IA-2026-CC-01) |
| **Purpose** | Track each control deficiency from identification to closure: management action plan (MAP), auditor assessment of the MAP's adequacy, validation procedure and closure criteria |
| **Sources** | F-2 observations; D-2 test results; D-4 analytics; B-4 walkthrough |
| **Prepared by / date** | Keerthana Veeramreddy, 2026-12-10 |
| **Reviewed by / date** | ______ |

*Management responses and dates are simulated for an audit training project. Exceptions, counts and amounts come from the project workpapers.*

## 1. Issue register
| Issue # | Issue | Rating | Source | Owner | Target date | Status |
|---|---|---|---|---|---|---|
| ISS-01 | Unapproved model threshold change (MC002); 193 credits, $4,891.75 | High | F-2 Obs 1; T12b, T13 | Manager, Care Analytics | 2027-02-28 | Open: MAP agreed |
| ISS-02 | Over-limit credits without approval (15, $7,554.81) and self-approval (7, $6,346.19) | High | F-2 Obs 2; T01, T10 | Director, Care Operations | 2027-03-31 | Open: MAP agreed |
| ISS-03 | GOODWILL credits without a ticket (116, $19,867.63) | Medium | F-2 Obs 3; T07 | Director, Care Operations | 2027-03-31 | Open: **revised MAP requested** |
| ISS-04 | Recurring billing-error credits not analysed by root cause (267 accounts, $27,987.07) | Medium | F-2 Obs 4; D-4 | Director, Billing Operations | 2027-03-31 | Open: MAP agreed |
| ISS-05 | Approval limits above policy for 3 users; no periodic limit review | Medium | T11; B-4 | IT Access Management | 2027-01-31 | Open: MAP agreed |
| ISS-06 | Credits issued after termination (9, $399.64); access removal has no SLA | Medium | T09; B-4 | IT Access Management | 2027-01-31 | Open: MAP agreed |
| ISS-07 | No evidence of monthly supervisor review (C9) | Medium | B-4; C-2 EA-07 | Team Supervisors | 2027-01-31 | Open: MAP agreed |
| ISS-08 | SOP-CC-022 outdated vs. policy v3.1; annual review missed | Low | B-4; B-2 | Customer Care Training Team | 2027-01-31 | Open: MAP agreed |

## 2. Management action plans and auditor assessment
| Issue # | Management action plan (simulated) | Auditor assessment of MAP | Basis |
|---|---|---|---|
| ISS-01 | Lock model configuration so that threshold changes require an approved change ticket; monthly reconciliation of the configuration log to tickets; review the 193 credits and recover unsupported amounts | **Adequate** | Addresses cause (no system enforcement), detection, and impact |
| ISS-02 | Configure billing to block self-approval and to hold over-limit credits until a different L3/L4 approves | **Adequate** | Preventive system control replaces reliance on behaviour |
| ISS-03 | *Initial MAP:* retrain reps on the GOODWILL ticket requirement | **Inadequate** | Training does not fix the cause: the system allows posting without a ticket (B-4). |
| ISS-03 | *Revised MAP requested:* make ticket ID mandatory for GOODWILL in billing; monthly supervisor sample review of GOODWILL credits | Pending management response | Escalated to Director, Care Operations on 2026-12-10 |
| ISS-04 | Monthly root-cause report of credits by reason code; billing defects behind repeat BILLING_ERROR credits logged and fixed by Billing Operations | **Adequate** | Addresses the cause (upstream defects) rather than the symptom |
| ISS-05 | Correct the 3 limits; quarterly review of approval limits against HR job level | **Adequate** | Corrects exceptions and adds a periodic detective control |
| ISS-06 | Automated HR-to-billing termination feed; interim same-day manual removal SLA | **Adequate** | Addresses timeliness; interim control until the feed is live |
| ISS-07 | Supervisors sign off the monthly report in the ticketing tool; report completeness validated once by IT (IPE) | **Adequate** | Creates review evidence and confirms report reliability |
| ISS-08 | Update SOP-CC-022 to policy v3.1 and add the SOP to the annual policy review calendar | **Adequate** | Corrects conflicts and prevents recurrence |

## 3. Validation and closure
| Issue # | Validation procedure (performed after the target date) | Closure criteria |
|---|---|---|
| ISS-01 | Inspect configuration settings; re-run T13 on the next quarter's change log; inspect recovery evidence for the 193 credits | No change without ticket and approver; recovery review documented |
| ISS-02 | Attempt a self-approval and an over-limit posting in the test environment; re-run T01 and T10 on the next quarter | System blocks both; zero exceptions |
| ISS-03 | Confirm the ticket field is mandatory for GOODWILL; re-run T07; inspect 3 months of supervisor sample reviews | Zero GOODWILL credits without a ticket; reviews evidenced |
| ISS-04 | Inspect 3 monthly root-cause reports and the defect log; re-run D-4 E2 | Reports produced; repeat billing-error accounts declining |
| ISS-05 | Re-run T11; inspect one quarterly limit review with sign-off | Zero limits above policy; review evidenced |
| ISS-06 | Re-run T09; inspect the feed configuration and a sample of terminations | Zero credits after termination; removal within SLA |
| ISS-07 | Inspect 3 months of supervisor sign-offs; inspect IT's report validation | Sign-off for every team, every month |
| ISS-08 | Inspect SOP v1.5 against policy v3.1 | No conflicts; review date set |

**Rule for closure:** an issue is closed only when validation evidence meets the closure criteria. If the action is not adequate, the issue stays open and is re-escalated to management until it is resolved.

## 4. Conclusion
8 issues open; 7 MAPs assessed as adequate. One MAP (ISS-03) was rejected as inadequate, because training alone does not prevent GOODWILL credits without a ticket; a revised MAP has been requested. Validation is scheduled after each target date.

**Preparer:** ______  **Reviewer:** ______
