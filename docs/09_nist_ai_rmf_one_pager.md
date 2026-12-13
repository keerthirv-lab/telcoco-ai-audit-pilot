# E-5 AI Risk Assessment – NIST AI Risk Management Framework

| | |
|---|---|
| **Workpaper ref** | E-5 |
| **Engagement** | TelcoCo Billing Credits & Adjustments Audit, Q3 2026 (IA-2026-CC-01) |
| **Framework** | NIST AI Risk Management Framework 1.0: Govern, Map, Measure, Manage |
| **Scope** | **Part A:** how the audit governed its own AI use (investigation agent and AI assistants). **Part B:** how the audit assessed the business's AI, the credit auto-approval model. |
| **Sources** | E-2, E-3, E-4 (agent); D-2 tests T12, T12b, T12c, T13 (model); B-4 walkthrough |
| **Prepared by / date** | Keerthana Veeramreddy, 2026-12-09 |
| **Reviewed by / date** | Engagement lead (simulated), 2026-12-13; review notes in A-5 |

*Fictional company and data, created for an audit training project.*

---

## Part A – Our own AI use (the investigation agent and AI assistants)

| NIST function | What it asks | What this pilot did | Evidence |
|---|---|---|---|
| **Govern** | Accountability, policies, roles | The auditor owns every conclusion, and AI output is treated as unreviewed evidence. Every AI-assisted step is disclosed in the README. Prompts are versioned with the reason for each change. The API key is kept in Colab Secrets. Fictional data only: no customer PII sent to a model. | E-2; README |
| **Map** | Context, intended use, limits | Intended use: gather evidence and draft findings for 20 SQL-flagged credits. Not used for: deciding whether a credit is an exception (deterministic SQL does that) or the final risk rating (the auditor decides). The agent has 5 **read-only** lookup tools, no write access, and at most 8 tool calls per credit. | E-2; `notebook/03` |
| **Measure** | Test performance, reliability, errors | The auditor did a blind review **before** seeing AI output. The agent was graded against a planted answer key: ticket conclusions **20 / 20** correct. Automated checks passed 20 / 20 (quotes match the source, evidence comes only from tools actually called, cited tickets exist). v2: consistency re-run 2 of 3 identical; agreement with the blind review: justification 13 / 20, risk 8 / 20. **v3 (2026-12-09):** risk rating matches the auditor final on 16 / 20 (v2: 11 / 20); consistency re-run 3 of 3 identical. | E-3, E-4; agent log |
| **Manage** | Respond to risks found, monitor, improve | Every conclusion was approved or overridden: **11 approved, 9 overridden** (all of them risk ratings lowered). Root cause: the agent misapplied two policy rules. It cited "no approver" on 10 credits that were within the rep's limit, and a low model score on 7 manually approved credits. Fix: prompt v3 states both rules explicitly. Re-run on 2026-12-09: approver rule misapplied on 1 credit (v2: 10), model-score rule on manual credits 0 (v2: 7). | E-4 Summary sheet; E-2 |

**Residual risk (Part A):** The agent is reliable for evidence gathering. Its risk ratings improved with v3 but stay advisory: the auditor approves every conclusion, and v3 must be confirmed on a new sample because it was measured on the same 20 credits used to write it.

---

## Part B – The business's AI: credit auto-approval model

TelcoCo auto-approves credits of $50 or less when a model score meets the threshold (POL-CC-014 §3.8: 0.80; changes need an approved change ticket).

| NIST function | Expected control | What the audit found | Test |
|---|---|---|---|
| **Govern** | Model changes approved via change management | **Gap.** Change MC002 (2026-08-20) lowered the threshold from 0.80 to 0.70 with **no change ticket and no approver**. It was reversed on 2026-09-18 (MC003, ticketed). | T13 |
| **Map** | Documented decision rule | The policy documents the rule, but the model ran outside it for about 4 weeks. | T12, T13 |
| **Measure** | Outcomes monitored vs. policy and across groups | **193 credits ($4,891.75)** were approved only because of the unapproved change, and **8 credits ($585.80)** were auto-approved outside policy. Approval rates by region were similar (21.3%–22.7%): no sign of bias. | T12b, T12, T12c |
| **Manage** | Exceptions detected; model risk escalated | No monitoring evidence was provided for the period. The change was identified by the audit, not by the business. | T12b, T13 |

**Conclusion (Part B):** Model change management (C10) and model outcome monitoring (R13) are not effective; reported as Observation 1 in F-2.

**Recommendations:** (1) Enforce change management on model configuration: no threshold change without an approved ticket. (2) Monitor auto-approvals monthly against the threshold in effect, with an alert on any configuration change. (3) Review the 193 credits approved under the unapproved threshold; recover any that are unsupported. (4) Escalate validation of the scoring model itself to model risk / data science (outside this pilot's scope).

**Preparer:** Keerthana Veeramreddy  **Reviewer:** Engagement lead (simulated), see A-5
