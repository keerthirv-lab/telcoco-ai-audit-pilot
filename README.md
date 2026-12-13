# Agentic AI Audit Pilot – Billing Credits & Adjustments

> **All data in this repository is fictional.** "TelcoCo" is a made-up company. No real customers, employees, or company data are used.

## At a glance
- **Full-population testing:** 21 SQL queries (16 audit tests, 5 data-validation checks) on all **5,074** credits in Q3. **174 credits flagged, $31,111.65** (13.5% of credit dollars, about $124K a year).
- **Financial audit of the general ledger:** reconciled the billing subledger to the GL by day and tested cut-off, every manual journal entry, classification and accruals (7 tests, 3 GL data checks). **Q3 net revenue overstated by $45,508.09** and operating income by **$17,721.94**. One $15,000 top-side entry, self-approved by the Controller after close with no support, met 6 of 6 management-override indicators and was escalated to the CAE.
- **Tool-using AI agent:** investigated 20 flagged credits with 5 read-only lookup tools. Its ticket conclusions matched the answer key on **20 of 20**.
- **Human in the loop:** the auditor approved 11 and overrode 9 of the agent's conclusions. Prompt v3, rewritten from that review, raised agreement with the auditor's final risk rating from **11 to 16 of 20** and cut rule errors from **18 to 1**.
- **Advisory:** an early risk and controls memo on a proposed expansion of auto-approval (independence safeguards, coordination with ERM, Compliance and Model Risk).
- **Reporting and governance:** 6 draft audit observations (each with mitigating factors), a Looker Studio dashboard, and a NIST AI RMF one-pager.

## Problem
Billing credits and adjustments are a common revenue-leakage and fraud risk in telecom: unauthorized credits, reps crediting their own or related accounts, and credits split to stay under approval limits. TelcoCo also uses an automated model that auto-approves small credits.

## Approach
End-to-end, risk-based audit (IIA Global Internal Audit Standards) across the **operational** (credit process and efficiency), **technology** (ITGC, auto-approval model, AI) and **financial** (recording of credits in the general ledger) domains, using AI and analytics in every phase:

| Phase | What | Tools |
|---|---|---|
| Planning | Process narrative → risks, RCM, audit program, scope memo | Microsoft Copilot |
| Data validation | Completeness & accuracy reconciliation, sample re-performance | BigQuery SQL |
| Testing | Business, ITGC (access/SOD/UAR) and automated-decision tests on all 5,074 credits | BigQuery SQL |
| Financial testing | Subledger-to-GL reconciliation, cut-off, journal entry testing (authorization and override risk), classification, accruals; summary of misstatements | SQL (BigQuery syntax, run locally with DuckDB) |
| Investigation | LLM agent reviews justifications, drafts findings, human-in-the-loop review | Python, gpt-oss-120b (open model) via Groq API |
| Reporting | Draft audit observations, dashboard, quantified leakage, NIST AI RMF governance | Looker Studio, NIST AI RMF |

## Architecture

### End-to-end pipeline
```mermaid
flowchart LR
    A["Source data<br/>data/*.csv"] --> B["Data validation<br/>V1–V8 (credits and GL)"]
    B --> C["SQL audit tests T01–T13<br/>full population, no AI"]
    C --> D["Exceptions<br/>174 credits, $31,111.65"]
    D --> E["Sample of 20<br/>flagged credits"]
    E --> F["Investigation agent<br/>LLM + read-only tools"]
    E --> G["Auditor blind review<br/>done before the agent ran"]
    F --> H["Auditor disposition<br/>approve / override"]
    G --> H
    D --> I
    B --> FT["Financial tests F01–F07<br/>GL vs. billing, cut-off, journal entries"]
    FT --> I
    H --> I["Reporting<br/>observations, Looker Studio,<br/>NIST AI RMF, misstatement schedule"]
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
| Financial test SQL (F01–F07, V6–V8) drafted with an AI assistant from the audit program | Results compared with the planted answer key (all 6 planted errors found, legitimate entries cleared); every exception traced to source ([`outputs/16_financial_testing_workpaper.md`](outputs/16_financial_testing_workpaper.md), section 2) |
| Investigation agent (tool-using LLM, gpt-oss-120b via Groq) on 20 flagged credits | Auditor blind review first (drafted with AI assistance, reviewed by the auditor); agent graded against a planted answer key; automated checks on quotes/evidence; every conclusion approved or overridden by the auditor ([`outputs/09_agent_results_auditor_disposition.xlsx`](outputs/09_agent_results_auditor_disposition.xlsx)); prompt revised (v3) from the review and re-run |

Test execution itself is deterministic SQL (no AI), so every run is repeatable. Plain-English explanation of key tests: [`docs/06_sql_tests_explained.md`](docs/06_sql_tests_explained.md).

## Repository
**Workpaper index (A Planning – H Advisory):** [`docs/00_workpaper_index.md`](docs/00_workpaper_index.md). Every workpaper has a standard header (reference, objective, sources, preparer, reviewer) and a conclusion. Engagement lead review notes, responses and clearance are logged in [A-5](docs/13_review_notes_log.md) (simulated reviewer).

- [`data/`](data/) – fictional source data (CSV); column definitions in the [data dictionary](data/README.md)
- [`sql/`](sql/) – data validation and audit test queries
- [`analysis/`](analysis/) – efficiency and effectiveness analytics script (D-4) and the local runner for the financial tests (D-5)
- [`notebook/`](notebook/) – Colab notebooks: run all SQL tests (`01`), investigation agent (`03`, Groq; `02` is the same agent for the Gemini API)
- [`outputs/`](outputs/) – [workpaper index](outputs/README.md); RCM, audit program, test results, exception reperformance, agent run logs ([`agent_run_v2/`](outputs/agent_run_v2/), [`agent_run_v3/`](outputs/agent_run_v3/)), auditor disposition of agent results, dashboard data ([`dashboard/`](outputs/dashboard/)), financial test results ([`financial/`](outputs/financial/))
- [`docs/`](docs/) – workpaper index, review notes log (A-5), advisory memo, process narrative, AI use logs, test scripts, exception reperformance, investigation agent design, dashboard spec, NIST AI RMF assessment, draft audit observations; client documents and walkthrough notes in [`source_documents/`](docs/source_documents/)
- [`screenshots/`](screenshots/) – dashboard images

## How to run
1. **SQL tests:** load the CSVs in [`data/`](data/) into a BigQuery dataset named `telcoco_audit`, open [`notebook/01_run_all_audit_tests.ipynb`](notebook/01_run_all_audit_tests.ipynb) in Google Colab, set your project ID and run all cells.
2. **Financial tests:** run `pip install duckdb`, then `python3 analysis/run_financial_tests.py` from the repository root. To run them in BigQuery instead, run the optional cell in notebook `01` that loads the four `gl_*.csv` tables; the notebook then runs `sql/04_financial_tests.sql` with the other tests.
3. **Investigation agent:** open [`notebook/03_investigation_agent_groq.ipynb`](notebook/03_investigation_agent_groq.ipynb) in Colab, add a free Groq API key as the Colab Secret `GROQ_API_KEY`, and select Runtime → Run all. The notebook reads the data and the prompt ([`docs/07_investigation_agent_prompt.md`](docs/07_investigation_agent_prompt.md)) from this repository and downloads the results as a zip.

## Results
**Testing (SQL, full population of 5,074 credits):** 174 unique credits flagged, **$31,111.65 (13.5% of credit dollars)**, ≈ $124K a year if the quarter is typical. Largest drivers: GOODWILL credits with no ticket (116, $19,867.63), over-limit credits with no approval (15, $7,554.81), self-approval (7, $6,346.19), and an unapproved auto-approval threshold change (193 credits, $4,891.75). Details: [`outputs/07_test_results_summary.md`](outputs/07_test_results_summary.md).

**Financial audit (general ledger, workpaper D-5):** the GL extract was validated first (entries balance, trial balance agrees, numbering continuous). Then:

| Test | Finding | Effect on 4910 credits |
|---|---|---|
| F01 Daily subledger-to-GL reconciliation | Batch 2026-07-22 never posted; batch 2026-08-14 posted twice | –$3,348.49; +$2,861.32 |
| F02 Cut-off | Batches for 09-29 and 09-30 posted to October | –$5,434.77 |
| F06 Accruals | July accrual never reversed, so credits counted twice | +$3,200.00 |
| F03 / F04 Journal entries | $15,000 "Q3 credit true-up": self-approved by the Controller, no support, posted on a Saturday after close (6 of 6 override indicators); a $12,400 accrual approved by someone with no authority | –$15,000.00 |
| F05 Classification | $27,786.15 of promotional bill credits moved to marketing expense, against policy and ASC 606 | –$27,786.15 |
| **Total** | Correct Q3 credits $233,708.28; recorded $188,200.19 | **–$45,508.09** |

Net revenue is overstated by $45,508.09 and operating income by $17,721.94. Finance's own reconciliation showed no differences, because it compared the GL with a report built from the batches the interface sent. Root cause, escalation and action plans: [`outputs/16_financial_testing_workpaper.md`](outputs/16_financial_testing_workpaper.md), Observations 5 and 6.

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

**Draft audit observations:** six observations (four on the credit process, two on the general ledger) in condition / criteria / cause / risk / recommendation format, for engagement lead review: [`docs/10_audit_observations_draft.md`](docs/10_audit_observations_draft.md).

**Dashboard (Looker Studio):**

![Dashboard](screenshots/looker_studio_overview.png)

Bars by test add up to more than the flagged total because one credit can fail several tests; the scorecards count each credit once.

**AI governance (NIST AI RMF):** [`docs/09_nist_ai_rmf_one_pager.md`](docs/09_nist_ai_rmf_one_pager.md). Part A covers our own AI use, and Part B covers the company's auto-approval model (an unapproved threshold change; 193 credits, $4,891.75).

## Limitations
- **Fictional data with an answer key.** Exceptions were planted, so results could be graded. A real audit has no answer key, which is why reperformance and auditor judgment matter.
- **Small agent sample.** The agent reviewed 20 of the 174 flagged credits.
- **Prompt v3 was measured on the same 20 credits used to write it.** The improvement needs to be confirmed on a new sample.
- **Partial consistency check.** The free tier's daily token limit allowed the re-run on only 3 credits for each prompt version.
- **Free tools and self-review.** Personal accounts and free AI tiers were used (acceptable only because the data is fictional). The blind review was drafted with AI assistance and reviewed by the auditor; there was no real independent manager or QA review. The engagement lead review in [A-5](docs/13_review_notes_log.md) is simulated; each note matches a correction actually made during the project.
- **AI-drafted SQL.** The test queries were drafted with an AI assistant, then reviewed, reconciled and reperformed (see above).
- **Financial scope.** The financial work tests how credits are recorded in the general ledger (completeness, accuracy, cut-off, classification, journal entries). It is not a financial statement audit and gives no opinion. The GL data, the policy and the walkthrough are fictional, built to match the credit population.
- **Financial tests run locally.** F01–F07 ran in DuckDB on the CSV files. The same SQL is written for BigQuery but has not yet been run there. The Looker Studio dashboard does not include the financial results.

How a production version would differ: [`docs/00_project_guide_bot_vs_ai.md`](docs/00_project_guide_bot_vs_ai.md) (sections 4 and 5).

_All data is fictional._
