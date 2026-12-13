# G-1 Issue Tracker – Management Action Plans, Validation and Closure

| | |
|---|---|
| **Workpaper ref** | G-1 |
| **Engagement** | TelcoCo Billing Credits & Adjustments Audit, Q3 2026 (IA-2026-CC-01) |
| **Purpose** | Track each control deficiency from identification to closure: management action plan (MAP), auditor assessment of the MAP's adequacy, validation procedure and closure criteria |
| **Sources** | F-2 observations; D-2 test results; D-4 analytics; D-5 financial testing; B-4 and B-11 walkthroughs |
| **Prepared by / date** | Keerthana Veeramreddy, 2026-12-10; ISS-09 and ISS-10 added 2026-12-12 |
| **Reviewed by / date** | Engagement lead (simulated), 2026-12-13; review notes in A-5 |

*Management responses and dates are simulated for an audit training project. Exceptions, counts and amounts come from the project workpapers.*

## 1. Issue register
| Issue # | Issue | Rating | RCM ref (A-4) | Source | Owner | Target date | Status |
|---|---|---|---|---|---|---|---|
| ISS-01 | Unapproved model threshold change (MC002); 193 credits, $4,891.75 | High | R12 / C10; R13 gap | F-2 Obs 1; T12b, T13 | Manager, Care Analytics | 2027-02-28 | Open: MAP agreed |
| ISS-02 | Over-limit credits without approval (15, $7,554.81) and self-approval (7, $6,346.19) | High | R2 / C2; R4 gap | F-2 Obs 2; T01, T10 | Director, Care Operations | 2027-03-31 | Open: MAP agreed |
| ISS-03 | GOODWILL credits without a ticket (116, $19,867.63) | Medium | R7 / C5 | F-2 Obs 3; T07 | Director, Care Operations | 2027-03-31 | Open: **revised MAP requested** |
| ISS-04 | Recurring billing-error credits not analysed by root cause (267 accounts, $27,987.07) | Medium | R14 / C9 | F-2 Obs 4; D-4 | Director, Billing Operations | 2027-03-31 | Open: MAP agreed |
| ISS-05 | Approval limits above policy for 3 users; no periodic limit review | Medium | R10 / C8; no access review (gap) | T11; B-4 | IT Access Management | 2027-01-31 | Open: MAP agreed |
| ISS-06 | Credits issued after termination (9, $399.64); access removal has no SLA | Medium | R9 / C7 | T09; B-4 | IT Access Management | 2027-01-31 | Open: MAP agreed |
| ISS-07 | No evidence of monthly supervisor review (C9) | Medium | R14 / C9 | B-4; C-2 EA-07 | Team Supervisors | 2027-01-31 | Open: MAP agreed |
| ISS-08 | SOP-CC-022 outdated vs. policy v3.1; annual review missed | Low | None (procedure document, B-2) | B-4; B-2 | Customer Care Training Team | 2027-01-31 | Open: MAP agreed |
| ISS-09 | Credits not recorded completely and accurately in the GL: missing and duplicate interface batches, cut-off, unreversed accrual (net $2,721.94; AR overstated $5,921.94) | High | R15, R16, R19 / FC1, FC2, FC4, FC5 | F-2 Obs 5; F01, F02, F06 | Accounting Manager | 2027-01-15 | Open: MAP agreed |
| ISS-10 | Manual journal entries bypassed approval, period close and classification: JE-00110 $15,000.00, JE-00101 $27,786.15, JE-00064 $12,400.00 | High | R17, R18 / FC3, FC4, FC6 | F-2 Obs 6; F03, F04, F05 | Chief Financial Officer | 2027-01-31 | Open: MAP agreed; **JE-00110 under CAE review** |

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
| ISS-09 | Reconcile 4910 to the billing credit table by day; interface rejects duplicate batch dates and alerts on missing ones; period assigned by credit date; auto-reverse default for accruals and monthly 2150 reconciliation; post the D-5 corrections before the Q4 close | **Adequate** | Replaces a reconciliation that could not detect errors with an independent one, and adds preventive interface checks |
| ISS-10 | ERP enforces approval limits, blocks self-approval and locks closed periods for all roles; approver access removed from Senior Accountant; CFO approves all Controller entries; manual entry review run after the last posting; JE-00101 reversed; support requested for JE-00110 | **Adequate**, except JE-00110 | System enforcement replaces reliance on behaviour. JE-00110 stays with the CAE until support is assessed |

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
| ISS-09 | Re-run F01, F02 and F06 on Q4; inspect the new daily reconciliation for 3 months; test the interface by re-sending a posted batch in the test environment | Zero unreconciled days; duplicate batch rejected; corrections posted |
| ISS-10 | Attempt self-approval, an over-limit approval and a closed-period posting in the test environment; inspect the ERP role listing; re-run F03–F05 on Q4; inspect CFO approval of Controller entries | All three blocked; Senior Accountant has no approver role; zero exceptions; JE-00110 resolved by the CAE |

**Rule for closure:** an issue is closed only when validation evidence meets the closure criteria. If the action is not adequate, the issue stays open and is re-escalated to management until it is resolved.

## 4. Conclusion
10 issues open; 9 MAPs assessed as adequate (ISS-10 except for JE-00110, which is with the CAE). One MAP (ISS-03) was rejected as inadequate, because training alone does not prevent GOODWILL credits without a ticket; a revised MAP has been requested. Validation is scheduled after each target date.

**Preparer:** Keerthana Veeramreddy  **Reviewer:** Engagement lead (simulated), see A-5
