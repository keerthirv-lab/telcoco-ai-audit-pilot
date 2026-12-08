# Agentic AI Audit Pilot – Billing Credits & Adjustments

> **All data in this repository is fictional.** "TelcoCo" is a made-up company. No real customers, employees, or company data are used.

## Problem
Billing credits and adjustments are a common revenue-leakage and fraud risk in telecom: unauthorized credits, reps crediting their own or related accounts, and credits split to stay under approval limits. TelcoCo also uses an automated model that auto-approves small credits.

## Approach
End-to-end, risk-based operational audit (IIA Global Internal Audit Standards) using AI and analytics in every phase:

| Phase | What | Tools |
|---|---|---|
| Planning | Process narrative → risks, RCM, audit program, scope memo | Microsoft Copilot |
| Data validation | Completeness & accuracy reconciliation, sample re-performance | BigQuery SQL |
| Testing | Business, ITGC (access/SOD/UAR) and automated-decision tests on all 5,074 credits | BigQuery SQL |
| Investigation | LLM agent reviews justifications, drafts findings, human-in-the-loop review | Python, Gemini API; Groq (open models) as second model |
| Reporting | Dashboard, quantified leakage, NIST AI RMF governance | Looker Studio, NIST AI RMF |

## How AI was used and validated
AI output is treated like any other unreviewed evidence: nothing is relied on until the auditor checks it.

| AI-assisted work | How it was validated |
|---|---|
| Planning: RCM, audit program (Copilot) | 19-item human review log; RCM corrected (`docs/02_planning_agent_prompt.md`) |
| Process narrative from source documents (Copilot) | Scored against 15 planted issues: 12 caught, 0 invented (`outputs/06_narrative_agent_scorecard.md`) |
| Test SQL (T01–T13, V1–V5) drafted with an AI assistant from the audit program | Query logic reviewed, results reconciled to known exceptions, 6 exceptions reperformed against source data (6/6 confirmed) (`docs/05_exception_reperformance_workpaper.md`) |
| Investigation agent (tool-using LLM, gpt-oss-120b via Groq) on 20 flagged credits | Auditor blind review first; agent graded against a planted answer key; automated checks on quotes/evidence; every conclusion approved or overridden by the auditor (`outputs/09_agent_results_auditor_disposition.xlsx`) |

Test execution itself is deterministic SQL (no AI), so every run is repeatable. Plain-English explanation of key tests: `docs/06_sql_tests_explained.md`.

## Repository
- `data/` – fictional source data (CSV)
- `sql/` – data validation and audit test queries
- `notebook/` – Colab notebooks: run all SQL tests, investigation agent
- `outputs/` – RCM, audit program, test results, exception reperformance, agent run log (`agent_run_v2/`), auditor disposition of agent results, dashboard data (`dashboard/`)
- `docs/` – process narrative, prompts, SQL test explanations, dashboard spec, NIST AI RMF one-pager
- `screenshots/` – dashboard images

## Results
**Testing (SQL, full population of 5,074 credits):** 174 unique credits flagged, **$31,111.65 (13.5% of credit dollars)**, ≈ $124K a year if the quarter is typical. Largest drivers: GOODWILL credits with no ticket (116, $19,867.63), over-limit credits with no approval (15, $7,554.81), self-approval (7, $6,346.19), and an unapproved auto-approval threshold change (193 credits, $4,891.75). Details: `outputs/07_test_results_summary.md`.

**Investigation agent (20 flagged credits):**

| Check | Result |
|---|---|
| Ticket conclusion vs. answer key | 20 / 20 correct |
| Quotes match source data / evidence only from tools called / cited tickets exist | 20 / 20 each |
| Agreement with auditor blind review – justification | 13 / 20 (all 7 differences were credits where the ticket changes the answer; the blind review did not look up tickets, and the agent matched the answer key on all 7) |
| Agreement with auditor blind review – risk | 8 / 20 |
| Consistency re-run (partial, daily token limit) | 2 / 3 identical; 1 risk rating changed High → Medium |
| Auditor decisions | 11 approved, 9 overridden (all risk ratings lowered) |

**What the review found:** the agent was strong at gathering and matching evidence but rated 18 of 20 credits High. It misapplied two policy rules: it cited a missing approver on 10 credits that were within the rep's own limit, and a low model score on 7 manually approved credits (the score rule applies only to auto-approval). Final risk after review: High 9, Medium 8, Low 3. Next prompt version will state both rules explicitly; the final risk call stays with the auditor.

**Dashboard (Looker Studio):**

![Dashboard](screenshots/looker_studio_overview.png)

Bars by test add up to more than the flagged total because one credit can fail several tests; the scorecards count each credit once.

**AI governance (NIST AI RMF):** `docs/09_nist_ai_rmf_one_pager.md`. Part A covers our own AI use, and Part B covers the company's auto-approval model (an unapproved threshold change; 193 credits, $4,891.75).

_All data is fictional._
