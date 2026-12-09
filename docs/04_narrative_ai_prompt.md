# Narrative AI (Copilot) – Prompt Log (Documents → Process Narrative)

**Tool:** Microsoft Copilot  |  **Prompt version:** v3  |  **Date:** 2026-12-06
**Inputs (fictional):**
- `docs/source_documents/POL-CC-014_Customer_Credit_Policy.md`
- `docs/source_documents/SOP-CC-022_Issuing_Credits.md`
- `docs/source_documents/WT-01_Walkthrough_Transcript.md`

## Prompt v3
```
You are an internal auditor documenting a process for a risk-based audit
(IIA Global Internal Audit Standards).

Using ONLY the three source documents below (a policy, an SOP and a
walkthrough transcript for a fictional company, TelcoCo), write a process
narrative for the billing credits and adjustments process.

Rules:
1. After every sentence, cite the source in brackets, e.g. [POL 3.5],
   [SOP step 4], [WT – SP]. If a sentence has no source, write [UNSUPPORTED].
2. Keep every number, job level, role and "must / must not" statement.
   Do not summarize them away.
3. Where the sources DISAGREE, do not pick one. List it in a section
   called "Conflicts to resolve with process owner".
4. Separate what the POLICY says should happen from what the WALKTHROUGH
   says actually happens.
5. End with a section "Control design gaps observed" listing anything
   where no control exists or a control does not work as the policy requires.
6. Do not rate risks or make recommendations.

SOURCE 1 – POLICY:
[paste POL-CC-014]

SOURCE 2 – SOP:
[paste SOP-CC-022]

SOURCE 3 – WALKTHROUGH TRANSCRIPT:
[paste WT-01]
```

## AI output
Saved to `outputs/05_narrative_ai_raw_output.md` (unedited).

## Human review
Scored against the planted-issue key: AI caught **12 of 15**, 0 invented statements. See `outputs/06_narrative_ai_scorecard.md`.

Use `docs/03_verify_ai_output_checklist.md`. Before reading the AI output, do step 1: list the facts, conflicts and gaps you find in the three documents yourself.
