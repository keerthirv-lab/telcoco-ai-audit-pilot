# Agentic AI Audit Pilot – Billing Credits & Adjustments

> **All data in this repository is fictional.** "TelcoCo" is a made-up company. No real customers, employees, or company data are used.

## At a glance
- **Full-population testing:** 21 SQL queries (16 audit tests, 5 data-validation checks) on all **5,074** credits in Q3. **174 credits flagged, $31,111.65** (13.5% of credit dollars, about $124K a year).
- **Tool-using AI agent:** investigated 20 flagged credits with 5 read-only lookup tools. Its ticket conclusions matched the answer key on **20 of 20**.
- **Human in the loop:** the auditor approved 11 and overrode 9 of the agent's conclusions. Prompt v3, rewritten from that review, raised agreement with the auditor's final risk rating from **11 to 16 of 20** and cut rule errors from **18 to 1**.
- **Reporting and governance:** 3 draft audit observations, a Looker Studio dashboard, and a NIST AI RMF one-pager.

## Problem
Billing credits and adjustments are a common revenue-leakage and fraud risk in telecom: unauthorized credits, reps crediting their own or related accounts, and credits split to stay under approval limits. TelcoCo also uses an automated model that auto-approves small credits.

## Approach
End-to-end, risk-based operational audit (IIA Global Internal Audit Standards) using AI and analytics in every phase:

| Phase | What | Tools |
|---|---|---|
| Planning | Process narrative → risks, RCM, audit program, scope memo | Microsoft Copilot |
| Data validation | Completeness & accuracy reconciliation, sample re-performance | BigQuery SQL |
| Testing | Business, ITGC (access/SOD/UAR) and automated-decision tests on all 5,074 credits | BigQuery SQL |
| Investigation | LLM agent reviews justifications, drafts findings, human-in-the-loop review | Python, gpt-oss-120b (open model) via Groq API |
| Reporting | Draft audit observations, dashboard, quantified leakage, NIST AI RMF governance | Looker Studio, NIST AI RMF |

## Architecture

### End-to-end pipeline
```mermaid
flowchart LR
    A["Source data<br/>data/*.csv"] --> B["BigQuery<br/>V1–V5 data validation"]
    B --> C["SQL audit tests T01–T13<br/>full population, no AI"]
    C --> D["Exceptions<br/>174 credits, $31,111.65"]
    D --> E["Sample of 20<br/>flagged credits"]
    E --> F["Investigation agent<br/>LLM + read-only tools"]
    E --> G["Auditor blind review<br/>done before the agent ran"]
    F --> H["Auditor disposition<br/>approve / override"]
    G --> H
    D --> I
    H --> I["Reporting<br/>observations, Looker Studio,<br/>NIST AI RMF"]
    P["Planning (Copilot)<br/>RCM + audit program"] -.-> C
```

### Investigation agent (one credit)
```mermaid
flowchart TD
    S["Input: credit_id + test that flagged it"] --> L["LLM: gpt-oss-120b via Groq<br/>prompt v3, temperature 0"]
    L -->|"chooses a tool"| T["Read-only tools<br/>get_credit · get_rep · get_account<br/>get_related_credits · get_ticket"]
    T -->|"result"| L
    L -->|"done, or 8 tool calls reached"| J["Final answer: JSON<br/>validated against a fixed schema"]
    J --> K["Automated checks<br/>quote matches source · cited ticket exists<br/>evidence matches tools used · re-run consistency"]
    K --> R["Auditor approves or overrides"]
    L -.->|"every step"| LOG["agent_log.jsonl + results.json"]
    T -.-> LOG
```

**Controls on the agent:** read-only tools only, at most 8 tool calls per credit, temperature 0, fixed output schema, every step logged before the next, API key in Colab Secrets, and no conclusion is used until the auditor approves or overrides it. The agent investigates exceptions; it does not find them (the SQL tests do).

### Example: one agent run (credit C001455, prompt v3)
Taken from the run log [`outputs/agent_run_v3/agent_log.jsonl`](outputs/agent_run_v3/agent_log.jsonl). The agent received only the credit ID and the tests that flagged it (T03 related party, T07 goodwill with no ticket), and chose its own lookups:

| Step | Tool the agent chose | What it found |
|---|---|---|
| 1 | `get_credit(C001455)` | $134.81 GOODWILL credit, manual, **no ticket**, justification "Per customer request." |
| 2 | `get_rep(R009)` | L2 rep, $250 limit, active, home address **7105 Walnut Rd, Fairmont** |
| 3 | `get_account(A00120)` | Customer account at **7105 Walnut Rd, Fairmont**, the rep's home address |
| 4 | `get_related_credits(R009, A00120, 2026-07-25)` | No other credits that day, so the credit was not split |
| – | `get_ticket` not called | No ticket ID to look up |

**Agent conclusion:** no ticket, justification **Unsupported**, risk **High**. It cited policy 3.2 (goodwill credits need a ticket) and 3.3 (no credits to the rep's own or household accounts), and drafted a finding and a follow-up email to the supervisor.
**Auditor decision:** approved, final risk High. (On the same credit, prompt v2 had wrongly cited a missing approver even though $134.81 is within the rep's $250 limit. Prompt v3 no longer made that error.)

## How AI was used and validated
AI output is treated like any other unreviewed evidence: nothing is relied on until the auditor checks it.

| AI-assisted work | How it was validated |
|---|---|
| Planning: RCM, audit program (Copilot) | 19-item human review log; RCM corrected ([`docs/02_planning_ai_prompt.md`](docs/02_planning_ai_prompt.md)) |
| Process narrative from source documents (Copilot) | Scored against 15 planted issues: 12 caught, 0 invented ([`outputs/06_narrative_ai_scorecard.md`](outputs/06_narrative_ai_scorecard.md)) |
| Test SQL (T01–T13, V1–V5) drafted with an AI assistant from the audit program | Query logic reviewed, results reconciled to known exceptions, 6 exceptions reperformed against source data (6/6 confirmed) ([`docs/05_exception_reperformance_workpaper.md`](docs/05_exception_reperformance_workpaper.md)) |
| Investigation agent (tool-using LLM, gpt-oss-120b via Groq) on 20 flagged credits | Auditor blind review first (drafted with AI assistance, reviewed by the auditor); agent graded against a planted answer key; automated checks on quotes/evidence; every conclusion approved or overridden by the auditor ([`outputs/09_agent_results_auditor_disposition.xlsx`](outputs/09_agent_results_auditor_disposition.xlsx)); prompt revised (v3) from the review and re-run |

Test execution itself is deterministic SQL (no AI), so every run is repeatable. Plain-English explanation of key tests: [`docs/06_sql_tests_explained.md`](docs/06_sql_tests_explained.md).

## Repository
**Workpaper index (A Planning – F Reporting):** [`docs/00_workpaper_index.md`](docs/00_workpaper_index.md). Every workpaper has a standard header (reference, objective, sources, preparer, reviewer) and a conclusion.

- [`data/`](data/) – fictional source data (CSV); column definitions in the [data dictionary](data/README.md)
- [`sql/`](sql/) – data validation and audit test queries
- [`analysis/`](analysis/) – efficiency and effectiveness analytics script (D-4)
- [`notebook/`](notebook/) – Colab notebooks: run all SQL tests (`01`), investigation agent (`03`, Groq; `02` is the same agent for the Gemini API)
- [`outputs/`](outputs/) – [workpaper index](outputs/README.md); RCM, audit program, test results, exception reperformance, agent run logs ([`agent_run_v2/`](outputs/agent_run_v2/), [`agent_run_v3/`](outputs/agent_run_v3/)), auditor disposition of agent results, dashboard data ([`dashboard/`](outputs/dashboard/))
- [`docs/`](docs/) – workpaper index, process narrative, AI use logs, test scripts, exception reperformance, investigation agent design, dashboard spec, NIST AI RMF assessment, draft audit observations; client documents and walkthrough notes in [`source_documents/`](docs/source_documents/)
- [`screenshots/`](screenshots/) – dashboard images

## How to run
1. **SQL tests:** load the CSVs in [`data/`](data/) into a BigQuery dataset named `telcoco_audit`, open [`notebook/01_run_all_audit_tests.ipynb`](notebook/01_run_all_audit_tests.ipynb) in Google Colab, set your project ID and run all cells.
2. **Investigation agent:** open [`notebook/03_investigation_agent_groq.ipynb`](notebook/03_investigation_agent_groq.ipynb) in Colab, add a free Groq API key as the Colab Secret `GROQ_API_KEY`, and select Runtime → Run all. The notebook reads the data and the prompt ([`docs/07_investigation_agent_prompt.md`](docs/07_investigation_agent_prompt.md)) from this repository and downloads the results as a zip.

## Results
**Testing (SQL, full population of 5,074 credits):** 174 unique credits flagged, **$31,111.65 (13.5% of credit dollars)**, ≈ $124K a year if the quarter is typical. Largest drivers: GOODWILL credits with no ticket (116, $19,867.63), over-limit credits with no approval (15, $7,554.81), self-approval (7, $6,346.19), and an unapproved auto-approval threshold change (193 credits, $4,891.75). Details: [`outputs/07_test_results_summary.md`](outputs/07_test_results_summary.md).

**Investigation agent (20 flagged credits):**

| Check | Prompt v2 | Prompt v3 |
|---|---|---|
| Ticket conclusion vs. answer key | 20 / 20 correct | 20 / 20 correct |
| Quotes match source data / evidence only from tools called / cited tickets exist | 20 / 20 each | 20 / 20 each |
| Agreement with auditor blind review – justification | 13 / 20 (all 7 differences were credits where the ticket changes the answer; the blind review did not look up tickets, and the agent matched the answer key on all 7) | – |
| Risk rating matches auditor's final rating | 11 / 20 | **16 / 20** |
| Risk split (High / Medium / Low) | 18 / 2 / 0 | 9 / 10 / 1 (auditor final: 9 / 8 / 3) |
| Approver rule misapplied (credit within rep's own limit) | 10 credits | 1 credit |
| Model-score rule applied to manual credits | 7 credits | 0 |
| Wrong policy citation | 1 | 0 |
| Consistency re-run (partial, daily token limit) | 2 / 3 identical | 3 / 3 identical |
| Auditor decisions | 11 approved, 9 overridden (all risk ratings lowered) | – |

**What the review found (v2):** the agent was strong at gathering and matching evidence but rated 18 of 20 credits High. It misapplied two policy rules: it cited a missing approver on 10 credits that were within the rep's own limit, and a low model score on 7 manually approved credits (the score rule applies only to auto-approval). Final risk after review: High 9, Medium 8, Low 3.

**Prompt v3 (rules stated explicitly):** agreement with the auditor's final risk rose from 11 to 16 of 20, and rule-misapplication errors fell from 18 to 1. Remaining differences: 3 small credits (under $35) the agent rated Medium and the auditor rated Low, and 1 auto-approved credit the agent rated Low that the auditor rated Medium as part of the systemic threshold issue. Human review also caught a new issue: on 3 credits the agent changed its justification label, and on one (C004952) the label contradicted its own reasoning. Conclusion: the agent is reliable for evidence gathering; the justification and risk call stay with the auditor. Run output: [`outputs/agent_run_v3/`](outputs/agent_run_v3/).

**Draft audit observations:** three observations in condition / criteria / cause / risk / recommendation format, for engagement lead review: [`docs/10_audit_observations_draft.md`](docs/10_audit_observations_draft.md).

**Dashboard (Looker Studio):**

![Dashboard](screenshots/looker_studio_overview.png)

Bars by test add up to more than the flagged total because one credit can fail several tests; the scorecards count each credit once.

**AI governance (NIST AI RMF):** [`docs/09_nist_ai_rmf_one_pager.md`](docs/09_nist_ai_rmf_one_pager.md). Part A covers our own AI use, and Part B covers the company's auto-approval model (an unapproved threshold change; 193 credits, $4,891.75).

## Limitations
- **Fictional data with an answer key.** Exceptions were planted, so results could be graded. A real audit has no answer key, which is why reperformance and auditor judgment matter.
- **Small agent sample.** The agent reviewed 20 of the 174 flagged credits.
- **Prompt v3 was measured on the same 20 credits used to write it.** The improvement needs to be confirmed on a new sample.
- **Partial consistency check.** The free tier's daily token limit allowed the re-run on only 3 credits for each prompt version.
- **Free tools and self-review.** Personal accounts and free AI tiers were used (acceptable only because the data is fictional). The blind review was drafted with AI assistance and reviewed by the auditor; there was no independent manager or QA review.
- **AI-drafted SQL.** The test queries were drafted with an AI assistant, then reviewed, reconciled and reperformed (see above).

How a production version would differ: [`docs/00_project_guide_bot_vs_ai.md`](docs/00_project_guide_bot_vs_ai.md) (sections 4 and 5).

_All data is fictional._
