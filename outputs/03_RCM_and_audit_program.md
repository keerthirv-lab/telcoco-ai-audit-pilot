# A-4 Risk Assessment, Risk and Control Matrix, Audit Program and Scope

| | |
|---|---|
| **Workpaper ref** | A-4 |
| **Engagement** | TelcoCo Billing Credits & Adjustments Audit, Q3 2026 (IA-2026-CC-01) |
| **Audit period** | 2026-07-01 to 2026-09-30 |
| **Purpose** | Identify key risks, map them to controls, define test procedures and set the audit scope |
| **Sources** | A-1 Preliminary process narrative; AI first draft A-3 (Copilot), reviewed and corrected per A-2 |
| **Prepared by / date** | Keerthana Veeramreddy, 2026-12-06 (AI-assisted draft, auditor reviewed and corrected) |
| **Reviewed by / date** | ______ |

> Items marked **ASSUMPTION** are not stated in the narrative and are confirmed or corrected in the walkthrough (B-4).
> Ratings are **inherent risk for planning**. No control conclusions are drawn until testing is complete.

## 1. Key Risks (inherent)

| Risk ID | Risk | Impact | Likelihood |
|---|---|---|---|
| R1 | Credits issued without a reason code or valid support, causing revenue leakage | High | Medium |
| R2 | Credits above the rep's approval limit post without approval by a different L3/L4 supervisor *(merged raw R2 + R3)* | High | Medium |
| R3 | **Split credits:** several credits to one account on the same day, each under the limit, to avoid approval *(added)* | High | Medium |
| R4 | **Self-approval:** the rep approves their own credit (segregation of duties) *(added; replaces generic raw R8)* | High | Medium |
| R5 | Credits issued to the rep's own or related accounts (fraud) | High | Medium |
| R6 | Credits issued on closed accounts | Medium | Medium |
| R7 | GOODWILL credits issued without a customer ticket | Medium | Medium |
| R8 | Reversals and re-issues are not linked or are re-issued at inflated amounts | Medium | Medium |
| R9 | **Terminated reps keep access and issue credits after leaving** *(likelihood raised from Low to Medium; no basis for Low before testing)* | High | Medium |
| R10 | Billing system approval limits exceed policy maximums for the job level | High | Medium |
| R11 | Auto-approval model approves credits outside policy (above $50 cap or below threshold) | High | Medium |
| R12 | Model threshold changed without a change ticket and approval | High | Medium |
| R13 | **Model outcomes are not monitored and the model has no named owner** (errors, unusual approval rates or bias go undetected) *(added; NIST AI RMF Govern/Measure)* | High | Medium |
| R14 | Monitoring reports are incomplete or reviews are not performed, so inappropriate credits go undetected | Medium | Medium |

## 2. Risk and Control Matrix (corrected)

| Risk | Control ID | Control (as described in narrative) | Type | Manual / Automated | Frequency | Owner | Design note |
|---|---|---|---|---|---|---|---|
| R1 | C1 | Policy requires a reason code on every credit | Preventive | **ASSUMPTION – enforcement unknown** | Per transaction | Care Ops Director | **Changed:** AI said the system enforces it; the narrative states policy only. Confirm whether the field is mandatory. |
| R2 | C2 | Credits above the rep's limit require approval by a different L3/L4 supervisor before posting | Preventive | **ASSUMPTION – workflow enforcement unknown** | Per transaction | Care Ops Director | Confirm in walkthrough |
| R3 | — | **None described** | — | — | — | — | **Design gap:** no control over split credits |
| R4 | — | **None described** | — | — | — | — | **Design gap:** no system block on self-approval |
| R5 | C3 | Policy prohibits credits to own or related accounts | Policy only | — | — | Care Ops Director | **Changed:** a policy is not a control. Design gap; only C9 may detect it. |
| R6 | C4 | Policy prohibits credits on closed accounts | Policy only | — | — | Care Ops Director | **Changed:** design gap; no system block described |
| R7 | C5 | Policy requires a customer ticket for GOODWILL credits | Policy only | — | — | Care Ops Director | **Changed:** design gap; no ticket validation described |
| R8 | C6 | Reversals and re-issues are linked to the original credit | **ASSUMPTION** | **ASSUMPTION** | Per transaction | Care Ops Director | No review of re-issued amounts described |
| R9 | C7 | HR notifies IT on termination so billing access is removed | Preventive | Manual | Per termination | HR / IT Access Mgmt | No timeliness criterion (SLA) defined |
| R9, R10 | — | **No periodic user access review** | — | — | — | — | **Design gap (added)** |
| R10 | C8 | IT sets approval limits from the job-level policy | Preventive | Manual | At setup / change | IT Access Mgmt | Only at setup; no periodic recheck |
| R11 | C9a | Model auto-approves only if amount ≤ $50 and score ≥ threshold | Preventive | Automated | Per transaction | **Model owner – none named** | **Changed:** AI listed the owner as "System"; every control needs a named person |
| R12 | C10 | Threshold changes require a change ticket and approver | Preventive | Manual | Per change | IT Change Mgmt | |
| R13 | — | **No model outcome monitoring or model owner described** | — | — | — | — | **Design gap (added)** |
| R1, R3–R7, R14 | C9 | Supervisors receive a monthly report of team credits | Detective | Manual | Monthly | Care Supervisors | Report content, completeness and review evidence are not described |
| R1, R11 | C11 | Finance reviews total monthly credits against budget | Detective | Manual | Monthly | Finance | Aggregate only; will not detect individual improper credits |

## 3. Audit Program (corrected; mapped to SQL tests)

| Control / Gap | Test objective | Test procedure | SQL test |
|---|---|---|---|
| C1 | Every credit has a reason code | Full population: flag blank reason codes. Walkthrough: inspect whether the field is mandatory in the system. | T05 |
| C2 | Over-limit credits had independent approval | Full population: credits > rep limit with no approver | T01 |
| R3 gap | Detect split credits | Same rep + account + day, ≥2 credits each under the limit, total above the limit | T02 |
| R5 gap | Detect related-party credits | Match account address/phone to the issuing rep | T03 |
| R6 gap | Detect credits on closed accounts | Credit date on or after the account closed date | T04 |
| C6 | Re-issues are valid | Reversals re-issued at a higher amount than the original | T06 |
| R7 gap | GOODWILL credits supported | GOODWILL credits with no ticket ID | T07 |
| R14 | Identify unusual rep activity | Rep total credits vs. peer median; Benford's Law on amounts | T08 |
| C7 | Terminated access removed timely; **no activity after termination** *(added)* | Credits with credit date after the rep's termination date | T09 |
| R4 gap | No self-approval | approver_id = rep_id | T10 |
| C8 / UAR gap | Approval limits within policy | Rep system limit vs. policy max for job level | T11 |
| C9a | Auto-approvals within policy | Auto-approved credits > $50 or score below the threshold in effect on that date | T12 |
| C10 | Threshold changes authorized | **Start from the model configuration change log** (not from tickets) and match every change to a ticket and approver *(changed: starting from tickets misses unticketed changes)* | T13 |
| R13 gap | Model outcomes monitored | Auto-approval rates by region/rep vs. norm; inquire about model owner and monitoring. **Model accuracy and bias validation: escalate to a model risk / data science specialist** *(changed from AI's "false positive/negative analysis")* | T12 + inquiry |
| C9 | Monthly supervisor review is effective | Inspect report and review evidence; **test report completeness and accuracy (IPE)** and whether it would show related-party credits *(added)* | Manual |
| C11 | Finance review performed | Inspect monthly budget comparison evidence | Manual |
| Efficiency | Process is efficient and effective | Credits by reason code and month; repeat credits by account; ticket-to-credit cycle time; approval mix and automation rate | D-4 (E1–E5) |

## 4. Scope Memo (corrected)

**Objective:** Assess (1) the design and operating effectiveness of controls over TelcoCo's billing credits and adjustments process, including the IT general controls and the automated auto-approval model that support it, and (2) the efficiency and effectiveness of the process: credit drivers and root causes, recurrence, processing time and use of automation (D-4).

**Period:** 2026-07-01 to 2026-09-30 (Q3 2026).

**In scope:** credit entry, manual and automated approval, reversals and re-issues, monitoring reports; billing system access (provisioning, termination, approval limits); auto-approval model operation, change management and governance.

**Out of scope:** billing rating and calculation; revenue recognition; customer care activity unrelated to credits. **Model accuracy and bias validation** is out of scope for this audit and is escalated to a model risk / data science specialist.

**Approach:** Risk-based, following the IIA Global Internal Audit Standards. Steps: walkthrough with the process owner to confirm the narrative and the ASSUMPTION items; data completeness and accuracy (IPE) validation; **full-population analytics** on all 5,074 credits; reperformance of selected exceptions from each high-risk test against source data before reporting (D-3); AI-assisted review of justification text with human review of every conclusion.

**Data sources (real engagement):** credit/adjustment table from the billing system; customer account master; HR roster plus billing user list; credit authorization matrix; model configuration log and change tickets. Data would be extracted from these systems and validated as IPE before testing. *(This pilot uses fictional data.)*

**Note on AI output:** The AI's draft rated control environments (e.g., "Authorization: Moderate to Strong") before any testing. These ratings were removed. Conclusions will be based only on test results.

## 5. Design Gaps to Test (from AI v2, corrected)

| Gap | Kept / changed |
|---|---|
| G1 Related-party credits: no control | Kept → test T03 |
| G2 Closed-account credits: no system block | Kept → test T04 |
| G3 Justification quality not reviewed | **Changed:** AI again assumed the system requires a reason code; corrected. Justification text is tested by the AI investigation agent (Step 4). |
| G4 Model governance | **Changed:** auditor tests owner, monitoring and change control; accuracy/bias validation escalated to a specialist |
| G5 Threshold configuration drift | Kept → test T13 (config log first) |
| G6 No periodic user access review | Kept, plus **added:** test activity after termination (T09) |
| G7 SoD | **Changed:** made specific: self-approval test (T10) |
| G8 Approval limits not reviewed | Kept → test T11 |
| G9 Reversal monitoring | Kept → test T06 |
| G10 Supervisor review evidence | Kept, plus report IPE test |
| G11 Finance review is aggregate only | Kept |
| G12 GOODWILL ticket not validated | Kept → test T07 |
| **Added:** split credits | AI missed it → test T02 |

Recommendations and risk ratings for findings are deferred until testing is complete.

## 6. Conclusion
Key risks, controls and design gaps are mapped to test procedures T01–T13 for full-population testing (D-1, D-2). ASSUMPTION items are resolved in the walkthrough (B-4).

**Preparer:** ______  **Reviewer:** ______
