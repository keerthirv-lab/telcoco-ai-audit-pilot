# Outputs – workpaper index

Workpapers in the order of the audit. Full index with workpaper references: [docs/00_workpaper_index.md](../docs/00_workpaper_index.md). Files that share a number belong together (for example, a summary and its full workbook).

| Ref | Phase | File | What it is |
|---|---|---|---|
| C-1 | Data validation | [`01_data_validation_workpaper.md`](01_data_validation_workpaper.md) | Completeness and accuracy checks (V1–V5) on the loaded data |
| A-3 | Planning | [`02_planning_ai_raw_output.md`](02_planning_ai_raw_output.md) | Unedited Copilot output: risks, RCM, audit program |
| A-3a | Planning | [`02_planning_ai_review.xlsx`](02_planning_ai_review.xlsx) | Auditor review of that output, item by item |
| A-4 | Planning | [`03_RCM_and_audit_program.md`](03_RCM_and_audit_program.md) | Reviewed and corrected RCM, audit program and scope |
| B-4 | Process understanding | [`03b_walkthrough_workpaper_WT-01.md`](03b_walkthrough_workpaper_WT-01.md) | Walkthrough workpaper: process confirmed, 2 transactions traced, control design assessment, open items |
| B-8 | Process understanding | [`04_narrative_rewrite_test.md`](04_narrative_rewrite_test.md) | Test: does AI drop or invent control criteria when rewriting a narrative? |
| B-6 | Process understanding | [`05_narrative_ai_raw_output.md`](05_narrative_ai_raw_output.md) | Unedited Copilot process narrative built from the source documents |
| B-7 | Process understanding | [`06_narrative_ai_scorecard.md`](06_narrative_ai_scorecard.md) | That narrative scored against 15 planted issues (12 caught, 0 invented) |
| D-2 | Testing | [`07_test_results_summary.md`](07_test_results_summary.md) | Results of all 21 SQL queries, compared with expected results |
| D-2a | Testing | [`07_test_results_all.xlsx`](07_test_results_all.xlsx) | Full results, one sheet per test |
| — | Testing | [`sql_results/`](sql_results/) | Raw CSV output of each query |
| D-3a | Testing | [`05_exception_reperformance.xlsx`](05_exception_reperformance.xlsx) | 6 exceptions traced back to source data (6/6 confirmed); write-up in [`docs/05`](../docs/05_exception_reperformance_workpaper.md) |
| E-3 | Investigation | [`08_blind_review_20_exceptions.xlsx`](08_blind_review_20_exceptions.xlsx) | Blind review of 20 flagged credits, completed before the agent ran (drafted with AI assistance, reviewed by the auditor) |
| — | Investigation | [`agent_run_v2/`](agent_run_v2/) | Agent run with prompt v2: full tool-call log and results |
| E-4 | Investigation | [`09_agent_results_auditor_disposition.xlsx`](09_agent_results_auditor_disposition.xlsx) | Agent vs. blind review vs. answer key, and the auditor's approve/override decision on each credit |
| — | Investigation | [`agent_run_v3/`](agent_run_v3/) | Agent run with prompt v3 (rules stated explicitly) |
| D-4 | Testing | [`10_efficiency_analytics_workpaper.md`](10_efficiency_analytics_workpaper.md) | Efficiency and effectiveness analytics (credit drivers, repeat credits, cycle time, automation); data in [`efficiency/`](efficiency/) |
| C-2 | External audit | [`11_external_audit_support_log.md`](11_external_audit_support_log.md) | Requests from the external auditor, populations provided, issues shared |
| — | Reporting | [`dashboard/`](dashboard/) | Data behind the Looker Studio dashboard |
| G-1 | Issue management | [`12_issue_tracker_and_remediation.md`](12_issue_tracker_and_remediation.md) | Action plans, adequacy assessment, validation and closure criteria |
| G-2 | Issue management | [`13_stakeholder_status_report.md`](13_stakeholder_status_report.md) | Status report to the process owner and engagement lead |
| B-11 | Financial – process understanding | [`14_financial_walkthrough_workpaper.md`](14_financial_walkthrough_workpaper.md) | How credits reach the general ledger; financial controls FC1–FC6 and design gaps; 2 transactions traced |
| C-3 | Financial – data validation | [`15_gl_data_validation_workpaper.md`](15_gl_data_validation_workpaper.md) | GL extract completeness and accuracy (V6–V8) |
| D-5 | Financial – testing | [`16_financial_testing_workpaper.md`](16_financial_testing_workpaper.md) | Subledger-to-GL reconciliation, cut-off, journal entry testing, classification, accruals; summary of misstatements |
| D-5a | Financial – testing | [`16_financial_test_results.xlsx`](16_financial_test_results.xlsx) | One sheet per financial test and the misstatement schedule; raw CSV output in [`financial/`](financial/) |

_All data is fictional._
