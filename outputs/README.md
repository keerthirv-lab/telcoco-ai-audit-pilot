# Outputs – workpaper index

Workpapers in the order of the audit. Files that share a number belong together (for example, a summary and its full workbook).

| Phase | File | What it is |
|---|---|---|
| Data validation | [`01_data_validation_workpaper.md`](01_data_validation_workpaper.md) | Completeness and accuracy checks (V1–V5) on the loaded data |
| Planning | [`02_planning_ai_raw_output.md`](02_planning_ai_raw_output.md) | Unedited Copilot output: risks, RCM, audit program |
| Planning | [`02_planning_ai_review.xlsx`](02_planning_ai_review.xlsx) | Auditor review of that output, item by item |
| Planning | [`03_RCM_and_audit_program.md`](03_RCM_and_audit_program.md) | Reviewed and corrected RCM, audit program and scope |
| Planning | [`04_narrative_rewrite_test.md`](04_narrative_rewrite_test.md) | Test: does AI drop or invent control criteria when rewriting a narrative? |
| Planning | [`05_narrative_ai_raw_output.md`](05_narrative_ai_raw_output.md) | Unedited Copilot process narrative built from the source documents |
| Planning | [`06_narrative_ai_scorecard.md`](06_narrative_ai_scorecard.md) | That narrative scored against 15 planted issues (12 caught, 0 invented) |
| Testing | [`07_test_results_summary.md`](07_test_results_summary.md) | Results of all 21 SQL queries, compared with expected results |
| Testing | [`07_test_results_all.xlsx`](07_test_results_all.xlsx) | Full results, one sheet per test |
| Testing | [`sql_results/`](sql_results/) | Raw CSV output of each query |
| Testing | [`05_exception_reperformance.xlsx`](05_exception_reperformance.xlsx) | 6 exceptions traced back to source data (6/6 confirmed); write-up in [`docs/05`](../docs/05_exception_reperformance_workpaper.md) |
| Investigation | [`08_blind_review_20_exceptions.xlsx`](08_blind_review_20_exceptions.xlsx) | Blind review of 20 flagged credits, completed before the agent ran (drafted with AI assistance, reviewed by the auditor) |
| Investigation | [`agent_run_v2/`](agent_run_v2/) | Agent run with prompt v2: full tool-call log and results |
| Investigation | [`09_agent_results_auditor_disposition.xlsx`](09_agent_results_auditor_disposition.xlsx) | Agent vs. blind review vs. answer key, and the auditor's approve/override decision on each credit |
| Investigation | [`agent_run_v3/`](agent_run_v3/) | Agent run with prompt v3 (rules stated explicitly) |
| Reporting | [`dashboard/`](dashboard/) | Data behind the Looker Studio dashboard |

_All data is fictional._
