# C-2 External Audit Support – Request (PBC) Log

| | |
|---|---|
| **Workpaper ref** | C-2 |
| **Engagement** | TelcoCo Billing Credits & Adjustments Audit, Q3 2026 (IA-2026-CC-01) |
| **Purpose** | Track requests from the external auditor for the Q3 revenue and credits controls work: populations and support pulled, questions answered, walkthrough coordination, and potential issues shared |
| **External auditor contact** | Senior Associate, external audit firm (fictional) |
| **Prepared by / date** | Keerthana Veeramreddy, 2026-12-08; updated 2026-12-12 (EA-08, GL items) |
| **Reviewed by / date** | Engagement lead (simulated), 2026-12-13; review notes in A-5 |

*Simulated request log for an audit training project. The requests are illustrative; every population, count and total comes from the project data and workpapers.*

## 1. Request log
| Req # | Date received | Request | Provided | Completeness / accuracy support | Date provided | Status |
|---|---|---|---|---|---|---|
| EA-01 | 2026-12-06 | Q3 2026 population of credits and adjustments | `credits.csv`: 5,074 records, $229,608.28 | Record count and dollar total agreed to source; no duplicates or out-of-period items (C-1) | 2026-12-06 | Closed |
| EA-02 | 2026-12-06 | Credit policy and procedure in effect for Q3 | POL-CC-014 v3.1 (B-1); SOP-CC-022 v1.4 (B-2) | Version and effective dates from document control blocks; SOP noted as outdated (B-4) | 2026-12-06 | Closed |
| EA-03 | 2026-12-06 | Walkthrough of credit approval and auto-approval | Walkthrough coordinated with process owner; B-4 shared for reliance | Two transactions traced end to end (C000712, C000006) | 2026-12-06 | Closed |
| EA-04 | 2026-12-07 | Billing user listing with approval limits | `reps.csv`: 60 users with job level, limit, status, termination date | Count agreed to C-1 (V1); limits compared with policy (T11: 3 exceptions) | 2026-12-07 | Closed |
| EA-05 | 2026-12-07 | Model configuration change log for Q3, with tickets | `model_config_changes.csv`: 3 changes | Log obtained from Care Analytics; MC002 has no ticket or approver (T13) | 2026-12-07 | Closed |
| EA-06 | 2026-12-07 | Question: is the reason code mandatory in the billing system? | Answer: no. The field accepts blanks; 20 credits ($641.53) have none | T05; B-4 open item 1 | 2026-12-07 | Closed |
| EA-07 | 2026-12-08 | Evidence of monthly supervisor review of the Team Credits Report (C9) | Not available: management has no sign-off evidence | B-4 open item 5 | — | Open: control cannot be relied on |
| EA-08 | 2026-12-11 | Q3 GL detail for accounts 1200, 2150, 4910 and 6250, trial balance and close calendar | `gl_journal_entries.csv` (110 entries), `gl_trial_balance.csv`, `gl_period_close.csv` | Entries balance, trial balance agrees to detail, numbering continuous (C-3) | 2026-12-12 | Closed |

## 2. Potential issues shared with the external auditor
| Date shared | Issue | Workpaper | Why it matters to the external auditor |
|---|---|---|---|
| 2026-12-07 | Unapproved model threshold change MC002 (193 credits, $4,891.75) | D-2 T12b/T13; F-2 Obs 1 | Automated control C9a cannot be relied on for 2026-08-20 to 2026-09-17 |
| 2026-12-07 | Over-limit credits without approval and self-approved credits ($13,901.00) | D-2 T01/T10; F-2 Obs 2 | Manual approval control C2 has exceptions |
| 2026-12-08 | No evidence of supervisor review (C9) | EA-07 | Detective control cannot be relied on |
| Pending CAE direction | GL recording errors and manual journal entry exceptions in 4910 (Q3 net revenue overstated $45,508.09) | D-5; F-2 Obs 5–6 | Affects revenue and journal entry testing. Includes a possible management override item, so the CAE decides what is shared and when |

## 3. Conclusion
Seven of eight requests were fulfilled with populations and support whose completeness was validated in C-1 and C-3. One remains open because management has no evidence of the supervisor review. Potential issues were shared within one business day of identification, except the GL items, which wait for CAE direction because one involves the Controller.

**Preparer:** Keerthana Veeramreddy  **Reviewer:** Engagement lead (simulated), see A-5
