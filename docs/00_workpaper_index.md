# Workpaper Index – Billing Credits & Adjustments Audit, Q3 2026

| | |
|---|---|
| **Engagement** | TelcoCo Billing Credits & Adjustments Audit (engagement IA-2026-CC-01) |
| **Audit period** | 2026-07-01 to 2026-09-30 |
| **Standards** | IIA Global Internal Audit Standards; NIST AI RMF 1.0 for AI use and AI-enabled controls; ASC 606 for classification of customer credits |
| **Domains** | Operational (credit process), technology (ITGC, auto-approval model, AI) and financial (recording of credits in the general ledger, added 2026-12-12) |
| **Prepared by** | Keerthana Veeramreddy, Auditor |
| **Reviewed by** | Engagement lead (simulated), 2026-12-13; review notes and clearance in A-5 |

*Fictional company, people and data, created for an audit training project.*

Workpapers are referenced by section: **A** Planning, **B** Process understanding, **C** Data reliability, **D** Testing, **E** AI-assisted investigation, **F** Reporting, **G** Issue management, **H** Advisory.

| Ref | Workpaper | File | Date |
|---|---|---|---|
| **A – Planning** | | | |
| A-1 | Preliminary process narrative | [docs/01_process_narrative.md](01_process_narrative.md) | 2026-12-06 |
| A-2 | AI use log: planning (Copilot), with auditor review | [docs/02_planning_ai_prompt.md](02_planning_ai_prompt.md) | 2026-12-06 |
| A-3 | AI output retained as evidence: planning (unedited) | [outputs/02_planning_ai_raw_output.md](../outputs/02_planning_ai_raw_output.md) | 2026-12-06 |
| A-3a | Auditor review of A-3, item by item | [outputs/02_planning_ai_review.xlsx](../outputs/02_planning_ai_review.xlsx) | 2026-12-06 |
| A-4 | Risk assessment, RCM, audit program and scope memo | [outputs/03_RCM_and_audit_program.md](../outputs/03_RCM_and_audit_program.md) | 2026-12-12 |
| A-5 | Review notes log: engagement lead review, preparer responses and clearance (simulated reviewer) | [docs/13_review_notes_log.md](13_review_notes_log.md) | 2026-12-13 |
| **B – Process understanding** | | | |
| B-1 | Customer Credit Policy POL-CC-014 (provided by client) | [docs/source_documents/POL-CC-014_Customer_Credit_Policy.md](source_documents/POL-CC-014_Customer_Credit_Policy.md) | 2026-12-06 |
| B-2 | SOP-CC-022 Issuing Credits (provided by client) | [docs/source_documents/SOP-CC-022_Issuing_Credits.md](source_documents/SOP-CC-022_Issuing_Credits.md) | 2026-12-06 |
| B-3 | Walkthrough meeting notes WT-01 (detailed) | [docs/source_documents/WT-01_Walkthrough_Transcript.md](source_documents/WT-01_Walkthrough_Transcript.md) | 2026-12-06 |
| B-4 | Walkthrough workpaper: transactions traced, design assessment | [outputs/03b_walkthrough_workpaper_WT-01.md](../outputs/03b_walkthrough_workpaper_WT-01.md) | 2026-12-06 |
| B-5 | AI use log: process narrative from source documents | [docs/04_narrative_ai_prompt.md](04_narrative_ai_prompt.md) | 2026-12-06 |
| B-6 | AI output retained as evidence: process narrative (unedited) | [outputs/05_narrative_ai_raw_output.md](../outputs/05_narrative_ai_raw_output.md) | 2026-12-06 |
| B-7 | AI narrative accuracy review (scored against 15 known issues) | [outputs/06_narrative_ai_scorecard.md](../outputs/06_narrative_ai_scorecard.md) | 2026-12-06 |
| B-8 | AI narrative rewrite test (criteria dropped or invented) | [outputs/04_narrative_rewrite_test.md](../outputs/04_narrative_rewrite_test.md) | 2026-12-06 |
| B-9 | Process flow with control points | [docs/11_process_flow.md](11_process_flow.md) | 2026-12-12 |
| B-10 | Journal Entry and Period-Close Policy POL-FIN-007 (provided by client) | [docs/source_documents/POL-FIN-007_Journal_Entry_and_Close_Policy.md](source_documents/POL-FIN-007_Journal_Entry_and_Close_Policy.md) | 2026-12-11 |
| B-11 | Walkthrough workpaper: recording credits in the general ledger, financial controls FC1–FC6 | [outputs/14_financial_walkthrough_workpaper.md](../outputs/14_financial_walkthrough_workpaper.md) | 2026-12-12 |
| **C – Data reliability** | | | |
| C-1 | Data completeness and accuracy (IPE) | [outputs/01_data_validation_workpaper.md](../outputs/01_data_validation_workpaper.md) | 2026-12-06 |
| C-2 | External audit support: request (PBC) log | [outputs/11_external_audit_support_log.md](../outputs/11_external_audit_support_log.md) | 2026-12-12 |
| C-3 | General ledger data completeness and accuracy (IPE) | [outputs/15_gl_data_validation_workpaper.md](../outputs/15_gl_data_validation_workpaper.md) | 2026-12-12 |
| **D – Testing** | | | |
| D-1 | Test scripts: key analytic tests | [docs/06_sql_tests_explained.md](06_sql_tests_explained.md) | 2026-12-12 |
| D-2 | Summary of test results (full population) | [outputs/07_test_results_summary.md](../outputs/07_test_results_summary.md) | 2026-12-07 |
| D-2a | Detailed results, one sheet per test | [outputs/07_test_results_all.xlsx](../outputs/07_test_results_all.xlsx) | 2026-12-07 |
| D-3 | Exception reperformance | [docs/05_exception_reperformance_workpaper.md](05_exception_reperformance_workpaper.md) | 2026-12-07 |
| D-3a | Reperformance workbook with source data | [outputs/05_exception_reperformance.xlsx](../outputs/05_exception_reperformance.xlsx) | 2026-12-07 |
| D-4 | Operational efficiency and effectiveness analytics | [outputs/10_efficiency_analytics_workpaper.md](../outputs/10_efficiency_analytics_workpaper.md) | 2026-12-10 |
| D-5 | Financial audit testing: recording of credits in the general ledger, summary of misstatements | [outputs/16_financial_testing_workpaper.md](../outputs/16_financial_testing_workpaper.md) | 2026-12-12 |
| D-5a | Financial test results, one sheet per test, and misstatement schedule | [outputs/16_financial_test_results.xlsx](../outputs/16_financial_test_results.xlsx) | 2026-12-12 |
| **E – AI-assisted investigation** | | | |
| E-1 | Procedure: review of AI output before reliance | [docs/03_verify_ai_output_checklist.md](03_verify_ai_output_checklist.md) | 2026-12-06 |
| E-2 | Investigation agent: design, controls and prompts | [docs/07_investigation_agent_prompt.md](07_investigation_agent_prompt.md) | 2026-12-08 |
| E-3 | Auditor blind review of 20 flagged credits (before agent run) | [outputs/08_blind_review_20_exceptions.xlsx](../outputs/08_blind_review_20_exceptions.xlsx) | 2026-12-07 |
| E-4 | Agent results and auditor disposition | [outputs/09_agent_results_auditor_disposition.xlsx](../outputs/09_agent_results_auditor_disposition.xlsx) | 2026-12-08 |
| E-5 | AI risk assessment under NIST AI RMF | [docs/09_nist_ai_rmf_one_pager.md](09_nist_ai_rmf_one_pager.md) | 2026-12-09 |
| **F – Reporting** | | | |
| F-1 | Reporting dashboard: specification and reconciliation | [docs/08_dashboard_spec.md](08_dashboard_spec.md) | 2026-12-08 |
| F-2 | Draft audit observations | [docs/10_audit_observations_draft.md](10_audit_observations_draft.md) | 2026-12-12 |
| **G – Issue management** | | | |
| G-1 | Issue tracker: action plans, adequacy assessment, validation and closure | [outputs/12_issue_tracker_and_remediation.md](../outputs/12_issue_tracker_and_remediation.md) | 2026-12-12 |
| G-2 | Stakeholder status report | [outputs/13_stakeholder_status_report.md](../outputs/13_stakeholder_status_report.md) | 2026-12-12 |
| **H – Advisory** | | | |
| H-1 | Advisory memo: proposed expansion of credit auto-approval (early risk and controls view, independence safeguards, coordination with ERM, Compliance and Model Risk) | [docs/12_advisory_memo_auto_approval_expansion.md](12_advisory_memo_auto_approval_expansion.md) | 2026-12-12 |

**Supporting files:** SQL queries in `sql/`; efficiency analytics and financial test scripts in `analysis/` (output in `outputs/efficiency/` and `outputs/financial/`); raw query output in `outputs/sql_results/`; agent run logs in `outputs/agent_run_v2/` and `outputs/agent_run_v3/`; dashboard data in `outputs/dashboard/`.
