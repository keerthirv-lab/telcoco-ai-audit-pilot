# Planning Agent – Prompt Log

**Tool:** Microsoft Copilot (copilot.microsoft.com)
**Prompt version:** v1
**Date run:** 2026-12-06
**Input:** `docs/01_process_narrative.md` (pasted below the prompt)

## Prompt v1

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

## Prompt v2 (follow-up, same chat)

```
add control gaps and recommendations
```

## Copilot output
Saved to `outputs/02_planning_agent_raw_output.md` (v1 sections 1-4, v2 section 5). This is the raw AI output, not edited.

## Human review – changes I made
| # | What Copilot produced | What I changed | Why |
|---|---|---|---|
| 1 | | | |
| 2 | | | |
| 3 | | | |

Reviewed and corrected version: `outputs/03_RCM_and_audit_program.md`
