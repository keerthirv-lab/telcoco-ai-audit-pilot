# Project Guide – What We Do in Each Step, Why, and Bot vs. AI vs. Human

This guide explains every step of the TelcoCo billing-credits audit pilot. For each step it covers:
- what we did and why
- which tool we used and why that tool
- whether the work is done by a **bot** (deterministic automation), **AI** (judgment on language) or the **auditor**
- how the step works in this pilot compared with a real audit

*All data is fictional.*

---

## 1. The rule: bot vs. AI vs. human

| Use a **bot / scheduled SQL** when… | Use an **AI agent** when… | The **auditor** must… |
|---|---|---|
| The rule is exact (amount > limit, date > termination date) | The work needs reading, summarizing or judgment on free text | Decide scope, risk and conclusions |
| You need the same answer every run (repeatable evidence) | A first draft saves time (risk and control matrix, narrative, finding, memo) | Review and approve every AI output |
| You are testing the full population | You are triaging many exceptions | Validate data (IPE) and reperform exceptions |
| Examples: pulling data, lookups, rule tests | Examples: is "Customer upset" support for a credit? | Sign off findings and talk to management |

**In short: the bot executes, the AI drafts and reasons, and the auditor decides.** AI is never used to run rule-based tests, because its answers can vary between runs. That is a control risk.

---

## 2. Tools – why each one

| Tool | Used for | Why this tool | In a real company |
|---|---|---|---|
| **BigQuery (SQL)** | Storing data, data validation, all 21 tests | Cloud SQL, free tier, handles full populations | The production data warehouse (BigQuery, Snowflake, Oracle, Teradata) via approved read-only access |
| **Google Colab** | Running all SQL tests in one click; running the AI agent | Free, browser-based, no install, connects to BigQuery and Gemini | An RPA bot, a scheduled SQL job, or an analytics platform (Alteryx, Python server) |
| **Microsoft Copilot** | Planning (risk and control matrix, audit program), narrative from documents | Common enterprise AI assistant, included in Microsoft 365 | Copilot inside the company's tenant (data stays in the company) |
| **Gemini API** | Investigation agent: judging justification text, drafting findings | Free API key, structured JSON output, temperature control | An approved enterprise LLM (Gemini/Vertex, Azure OpenAI) with AI governance sign-off |
| **Excel** | Reperformance workpaper, blind review, review logs | The standard auditor tool: filters and XLOOKUP | Same, or GRC tools (AuditBoard, ServiceNow IRM, Archer) |
| **Qlik Cloud** | Dashboard for management | Free trial, a common BI tool for audit dashboards | Qlik / Power BI / Tableau connected to live data |
| **GitHub** | Version control and audit trail for all queries, prompts and outputs | Shows exactly what was run, and when | Audit workpaper system plus a code repository for analytics scripts |
| **NIST AI RMF** | Governing our own AI use; auditing the company's auto-approval model | US standard framework for AI risk | Same, plus company AI policy, model risk management (SR 11-7 in banking) and the IIA AI Auditing Framework |

---

## 3. Step by step

### Step 0 – Understand the process and find the data
| | |
|---|---|
| **What** | Learn how billing credits work and which systems hold the data |
| **Why** | You can't test a control without knowing where its evidence lives |
| **Who** | **Auditor** (walkthroughs). AI can draft the data request list. |
| **Pilot** | The data was generated and handed over as 5 CSV files, so the sources were already known |
| **Real life** | Walkthrough with process owners → map each control to a system and field → data request (PBC list) to system owners → read the data dictionary. Same skill as confirming UAR populations (servers, Jenkins/Git repos) each quarter. |

### Step 1 – Load and validate the data (completeness and accuracy, IPE)
| | |
|---|---|
| **What** | Loaded 5 tables into BigQuery. Checks V1–V5: record counts, control totals, duplicates, broken links between tables, dates outside the period |
| **Why** | If the population is incomplete or wrong, every test result is wrong. External auditors check this first. |
| **Who** | **Bot / SQL** runs the checks; the **auditor** compares them to the source totals |
| **Pilot** | Compared against the row counts and totals of the generated files (5,074 credits, $229,608.28) |
| **Real life** | Compare against a system-generated report or a control total from the data owner; document the query and parameters; repeat each period |

### Step 2 – Planning with AI (risk and control matrix, audit program)
| | |
|---|---|
| **What** | Copilot turned the process narrative into risks, controls and test steps |
| **Why** | Planning is reading and structuring text, where AI saves the most time |
| **Who** | **AI** drafts; the **auditor** reviewed it (19-item review log) and corrected the matrix |
| **Pilot** | Fictional narrative, public Copilot |
| **Real life** | Copilot inside the company tenant; the AI output is a draft workpaper that the manager reviews; policies cross-checked against the real policy library |

### Step 2b – Process narrative from source documents
| | |
|---|---|
| **What** | Copilot wrote a narrative from a policy, an SOP and a walkthrough transcript, with planted conflicts |
| **Why** | To test whether AI can find conflicts between documents, and whether it makes things up |
| **Who** | **AI** drafts; the **auditor** scored it against an answer key: 12 of 15 caught, 0 invented |
| **Real life** | Teams transcript + policy + SOP → Copilot draft narrative → auditor confirms with the process owner. The scoring step shows that AI misses things, which is why human review is required. |

### Step 3 – Testing the full population (21 SQL tests)
| | |
|---|---|
| **What** | Business tests (over limit, split credits, related party, closed accounts…), ITGC tests (terminated users, self-approval, excess access, change management) and model tests (auto-approval threshold) |
| **Why** | Rules are exact, so a deterministic query over 100% of the population gives repeatable evidence |
| **Who** | **Bot / SQL.** The SQL was drafted with an AI assistant and validated by the auditor. **No AI at run time.** |
| **Pilot** | Colab notebook runs all queries and downloads the results |
| **Real life** | An RPA bot or a scheduled job runs prebuilt SQL against production each quarter: the bot pulls the full population and runs the comparisons. The auditor owns the test design and reviews the exceptions. |

### Step 3b – Reperform exceptions
| | |
|---|---|
| **What** | Traced 6 flagged credits back to the source data by hand. 6 of 6 confirmed, including one suspected false positive that turned out to be a real exception. |
| **Why** | Automated tests only flag. The auditor confirms the query logic is right before any exception becomes a finding. |
| **Who** | **Auditor** (Excel, filters/XLOOKUP) |
| **Real life** | Same: pick exceptions, inspect source evidence (tickets, approvals, HR records) and document the conclusion |

### Step 4 – Investigation agent (AI triage of exceptions)
| | |
|---|---|
| **What** | Gemini reads each flagged credit's justification and decides Supported / Partially / Unsupported, rates the risk and drafts a finding (condition, criteria, cause, effect, recommendation) |
| **Why** | Reading hundreds of free-text justifications is slow manual work, and a bot can't judge text |
| **Who** | **AI** drafts; the **auditor** approves or overrides each conclusion |
| **Controls over the AI** | Blind review first; temperature 0; the same items run twice for consistency; exact-quote check against the source; every prompt and response logged; API key in Secrets; no database access |
| **Pilot** | 20 sample exceptions, free Gemini API (it can be blocked by "high demand" errors, which is a real availability risk) |
| **Real life** | An enterprise LLM approved by AI governance, with data-privacy review (customer data!), production access controls and logging to the workpaper system |

### Step 5 – Reporting and governance
| | |
|---|---|
| **What** | Qlik dashboard, dollar-quantified business memo, NIST AI RMF one-pager (our AI use + the company's auto-approval model), escalation memo, pilot-to-production note |
| **Why** | Findings only matter if management understands the risk, the cost and who fixes it |
| **Who** | **Bot / BI** builds the charts; **AI** drafts the memos; the **auditor** edits and owns the conclusions |
| **Pilot** | 174 flagged credits = $31,112 (13.5% of credit dollars), about $124K a year |
| **Real life** | Report through the audit workflow (QA review, management responses, owners and due dates in ServiceNow / AuditBoard), dashboard on live data, follow-up on remediation |

---

## 4. Pilot vs. real life – the key differences

| Area | This pilot | Real audit |
|---|---|---|
| Data | Fictional CSVs, sources known | Data found through walkthroughs and requested from system owners |
| Data validation | Matched against known file totals | Matched against system reports or control totals; IPE documented for external audit |
| Access | Personal free accounts | Approved read-only access; access removed after the pilot |
| Running tests | Colab, by hand | RPA bot or scheduled job, every period |
| AI tools | Public/free versions | Enterprise versions approved by AI governance; no customer data in public tools |
| Review | Self-review | Senior/manager review, QA, external auditor reliance |
| Answer key | Known planted exceptions | None. That's why reperformance and professional judgment matter. |
| Reporting | Memo + dashboard | Formal report, management action plans, tracked remediation |

---

## 5. One-line summary
**Automation tests everything, AI speeds up the judgment and writing, and the auditor stays accountable for every conclusion.**
