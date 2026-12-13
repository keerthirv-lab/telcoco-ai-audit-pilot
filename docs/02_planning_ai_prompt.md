# A-2 AI Use Log – Planning (Risks, RCM, Audit Program, Scope)

| | |
|---|---|
| **Workpaper ref** | A-2 |
| **Engagement** | TelcoCo Billing Credits & Adjustments Audit, Q3 2026 (IA-2026-CC-01) |
| **Purpose** | Record the use of generative AI to draft planning documents, and the auditor's review of that draft before reliance |
| **AI tool** | Microsoft Copilot (copilot.microsoft.com) |
| **Prompt versions** | v1 (full request) and v2 (follow-up in the same chat) |
| **Input** | A-1 Preliminary process narrative (fictional; no confidential data) |
| **AI output** | A-3, retained unedited ([outputs/02_planning_ai_raw_output.md](../outputs/02_planning_ai_raw_output.md)) |
| **Reviewed output** | A-4 ([outputs/03_RCM_and_audit_program.md](../outputs/03_RCM_and_audit_program.md)) |
| **Review procedure** | E-1 Review of AI output before reliance |
| **Prepared by / date** | Keerthana Veeramreddy, 2026-12-06 |
| **Reviewed by / date** | Engagement lead (simulated), 2026-12-13; review notes in A-5 |

## 1. Prompt v1

```
You are an internal audit senior planning a risk-based operational audit,
following the IIA Global Internal Audit Standards.

Using the process narrative below for a fictional telecom company, "TelcoCo",
produce four outputs:

1. KEY RISKS – 8 to 12 risks covering revenue leakage, fraud, authorization,
   IT general controls (access, segregation of duties, change management)
   and the automated auto-approval model. For each risk, rate it High/Medium/Low
   for impact and likelihood.

2. RISK AND CONTROL MATRIX (RCM) – a table with columns:
   Risk ID | Risk | Control ID | Control description | Control type
   (Preventive/Detective) | Manual/Automated | Frequency | Control owner

3. AUDIT PROGRAM – for each control, a test step with columns:
   Control ID | Test objective | Test procedure | Data needed | Data analytics
   possible (Yes/No)

4. SCOPE MEMO – one page: objective, scope (period, process, systems),
   out of scope, approach (full-population data analytics where possible),
   key risks in scope, and the IIA Standards followed.

Rules: use only facts in the narrative. If you assume something, label it
"ASSUMPTION". Use tables. Do not invent company names or real data.

PROCESS NARRATIVE:
[paste docs/01_process_narrative.md here]
```

## 2. Prompt v2 (follow-up in the same chat)

```
add control gaps and recommendations
```

## 3. AI output
Retained unedited as A-3 (v1 sections 1–4, v2 section 5).

## 4. Auditor review – corrections made
**Summary:** 19 corrections across v1 and v2. The main pattern: the AI filled gaps with plausible but unstated facts, then stated that it had made no assumptions.

| # | AI output | Auditor correction | Basis |
|---|---|---|---|
| 1 | C1: "Billing system requires a reason code" | Policy only; enforcement marked ASSUMPTION | Narrative states a policy, not system enforcement. Data later showed blank reason codes. |
| 2 | "No assumptions were required" | Removed; ASSUMPTIONs labeled | False: C1, C3 and C4 had unstated assumptions |
| 3 | C3 and C4 marked "Automated/Workflow" | Marked ASSUMPTION | Not stated in narrative |
| 4 | C9–C11 (related party, closed accounts, GOODWILL ticket) listed as preventive controls | Reclassified as "policy only", design gaps | A policy is not a control unless something enforces it |
| 5 | No split-credit risk | Added R3 + test T02 | Classic way to avoid approval limits |
| 6 | R8/C8 SoD only repeated the over-limit approval | Replaced with self-approval risk + test T10 | Real SoD = approver must differ from requester |
| 7 | No periodic user access review | Added design gap | Approval limits only checked at setup |
| 8 | C4 owner = "System"; no model monitoring | Owner gap noted; added R13 model outcome monitoring | Every control needs a named owner; NIST AI RMF Govern/Measure |
| 9 | C5 test started from change tickets | Start from configuration change log | Tickets-first misses unticketed changes (completeness) |
| 10 | C7 test only checked access removal | Added credits-after-termination test (T09) | Shows whether late removal caused harm |
| 11 | C13 test did not check the report itself | Added report completeness & accuracy (IPE) | A review is only as good as its report |
| 12 | R2/R3 and R8/C3 overlapped | Merged | Duplicates |
| 13 | R7 likelihood Low | Medium | No basis for Low before testing |
| 14 | G3 (v2): "System requires reason codes" | Corrected | AI repeated its own v1 error after the follow-up |
| 15 | v2 rated control environments ("Moderate to Strong") | Removed | Conclusions without testing evidence |
| 16 | v2 gave recommendations at planning stage | Deferred to reporting | Recommendations follow test results |
| 17 | v2 missed split credits | Added | Same gap as #5 |
| 18 | G4: auditor performs false positive/negative analysis | Escalate accuracy/bias validation to specialist | Outside auditor expertise; auditor tests governance |
| 19 | v2 closing line graded itself as senior-auditor quality | Ignored | AI self-assessment is not evidence |

## 5. Conclusion
The AI draft was not relied upon as produced. All 19 corrections were made in A-4, which is the reviewed version used for the audit. Prompt improvement for later use: "List control design gaps only, label any assumption, and do not rate or recommend until testing is done" (applied in B-5).

**Preparer:** Keerthana Veeramreddy  **Reviewer:** Engagement lead (simulated), see A-5
