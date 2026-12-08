# NIST AI RMF One-Pager – TelcoCo Audit Pilot

**Framework:** NIST AI Risk Management Framework 1.0: **Govern, Map, Measure, Manage**. *All data is fictional.*
**Scope:** Part A covers how this audit governed its **own** AI use. Part B covers how the audit assessed the **business's** AI: TelcoCo's credit auto-approval model.

---

## Part A – Our own AI use (the investigation agent and AI assistants)

| NIST function | What it asks | What this pilot did | Evidence |
|---|---|---|---|
| **Govern** | Accountability, policies, roles | The auditor owns every conclusion, and AI output is treated as unreviewed evidence. Every AI-assisted step is disclosed in the README. Prompts are versioned with the reason for each change. The API key is kept in Colab Secrets. Fictional data only: no customer PII sent to a model. | README; prompt file (`docs/07`) |
| **Map** | Context, intended use, limits | Intended use: gather evidence and draft findings for 20 SQL-flagged credits. Not used for: deciding whether a credit is an exception (deterministic SQL does that) or the final risk rating (the auditor decides). The agent has 5 **read-only** lookup tools, no write access, and at most 8 tool calls per credit. | Agent notebook (`notebook/03`); project guide (`docs/00`) |
| **Measure** | Test performance, reliability, errors | The auditor did a blind review **before** seeing AI output. The agent was graded against a planted answer key: ticket conclusions **20 / 20** correct. Automated checks passed 20 / 20 (quotes match the source, evidence comes only from tools actually called, cited tickets exist). Consistency re-run: 2 of 3 identical, and 1 risk rating changed High → Medium. Agreement with the blind review: justification 13 / 20, risk 8 / 20. | Review workbook (`outputs/09`); agent log |
| **Manage** | Respond to risks found, monitor, improve | Every conclusion was approved or overridden: **11 approved, 9 overridden** (all of them risk ratings lowered). Root cause: the agent misapplied two policy rules. It cited "no approver" on 10 credits that were within the rep's limit, and a low model score on 7 manually approved credits. Fix: prompt v3 states both rules explicitly, then re-run and re-measure. | Review workbook, Summary sheet |

**Residual risk:** The agent is reliable for evidence gathering but not yet for risk rating. Its risk output stays advisory until prompt v3 is re-measured.

---

## Part B – The business's AI: credit auto-approval model

TelcoCo auto-approves credits of $50 or less when a model score meets the threshold (POL-CC-014 §3.8: 0.80; changes need an approved change ticket).

| NIST function | Expected control | What the audit found | Test |
|---|---|---|---|
| **Govern** | Model changes approved via change management | **Gap.** Change MC002 (2026-08-20) lowered the threshold from 0.80 to 0.70 with **no change ticket and no approver**. It was reversed on 2026-09-18 (MC003, ticketed). | T13 |
| **Map** | Documented decision rule | The policy documents the rule, but the model ran outside it for about 4 weeks. | T12, T13 |
| **Measure** | Outcomes monitored vs. policy and across groups | **193 credits ($4,891.75)** were approved only because of the unapproved change, and **8 credits ($585.80)** were auto-approved outside policy. Approval rates by region were similar (21.3%–22.7%): no sign of bias. | T12b, T12, T12c |
| **Manage** | Exceptions detected; model risk escalated | No monitoring evidence was provided for the period. The change was identified by the audit, not by the business. | T12b, T13 |

**Recommendations:** (1) Enforce change management on model configuration: no threshold change without an approved ticket. (2) Monitor auto-approvals monthly against the threshold in effect, with an alert on any configuration change. (3) Review the 193 credits approved under the unapproved threshold; recover any that are unsupported. (4) Escalate validation of the scoring model itself to model risk / data science (outside this pilot's scope).
