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
| Investigation | LLM agent reviews justifications, drafts findings, human-in-the-loop review | Python, Gemini API; GitHub Models (GPT) as second model |
| Reporting | Dashboard, quantified leakage, executive memo, NIST AI RMF governance | Qlik Cloud, NIST AI RMF |

## How AI was used and validated
AI output is treated like any other unreviewed evidence: nothing is relied on until the auditor checks it.

| AI-assisted work | How it was validated |
|---|---|
| Planning: RCM, audit program (Copilot) | 19-item human review log; RCM corrected (`docs/02_planning_agent_prompt.md`) |
| Process narrative from source documents (Copilot) | Scored against 15 planted issues: 12 caught, 0 invented (`outputs/06_narrative_agent_scorecard.md`) |
| Test SQL (T01–T13, V1–V5) drafted with an AI assistant from the audit program | Query logic reviewed, results reconciled to known exceptions, 6 exceptions reperformed against source data (6/6 confirmed) (`docs/05_exception_reperformance_workpaper.md`) |

Test execution itself is deterministic SQL (no AI), so every run is repeatable. Plain-English explanation of key tests: `docs/06_sql_tests_explained.md`.

## Repository
- `data/` – fictional source data (CSV)
- `sql/` – data validation and audit test queries
- `notebook/` – investigation agent (Colab)
- `outputs/` – RCM, audit program, findings, memos
- `docs/` – process narrative, governance one-pager
- `screenshots/` – dashboard images

## Results
_To be completed._
