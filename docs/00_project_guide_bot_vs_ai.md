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
| **Google Colab** | Running all SQL tests in one click; running the AI agent | Free, browser-based, no install, connects to BigQuery and AI model APIs | An RPA bot, a scheduled SQL job, or an analytics platform (Alteryx, Python server) |
| **Microsoft Copilot** | Planning (risk and control matrix, audit program), narrative from documents | Common enterprise AI assistant, included in Microsoft 365 | Copilot inside the company's tenant (data stays in the company) |
| **Groq API (gpt-oss-120b)** | Investigation agent: judging justification text, drafting findings | Free API key for an open model, tool calling, temperature control (Gemini API was tried first; its free tier failed on 503/429 errors) | An approved enterprise LLM (Gemini/Vertex, Azure OpenAI) with AI governance sign-off |
| **Excel** | Reperformance workpaper, blind review, review logs | The standard auditor tool: filters and XLOOKUP | Same, or GRC tools (AuditBoard, ServiceNow IRM, Archer) |
| **Looker Studio** | Dashboard for management | Free with a Google account (Qlik's trial needs a business email) | Qlik / Power BI / Tableau / Looker connected to live data |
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

### Step 3c – Financial audit: recording of credits in the general ledger (added 2026-12-12)
| | |
|---|---|
| **What** | Validated the GL extract (entries balance, trial balance agrees, numbering continuous), then tested how the Q3 credits were recorded: daily reconciliation of the billing subledger to the GL, cut-off, every manual journal entry (approver, limit, support, posting after close), journal entry risk scoring for management override, classification as contra-revenue, and accrual reversals. Built a summary of misstatements. |
| **Why** | The audit program covers operational, financial and technology domains. The credit tests show whether credits were *allowed*; the financial tests show whether they were *recorded correctly* in the books that feed revenue. |
| **Who** | **Bot / SQL** runs the tests (no AI at run time); the **auditor** traces every exception to source, quantifies the effect on revenue and operating income, and decides escalation |
| **Pilot** | Fictional GL built to match the 5,074 credits, with 6 planted errors and an answer key. All 6 found; legitimate entries cleared. Q3 net revenue overstated by $45,508.09 and operating income by $17,721.94. One $15,000 top-side entry (6 of 6 override indicators) escalated to the CAE. Run locally in DuckDB; same SQL written for BigQuery. |
| **Real life** | GL detail and trial balance pulled from the ERP (SAP, Oracle) with report parameters captured. Journal entry testing with a tool such as IDEA, ACL or SQL. Findings that involve senior finance staff go to the CAE and Audit Committee, and are coordinated with the external auditor. |

### Step 4 – Investigation agent (tool-using AI agent)
| | |
|---|---|
| **What** | The agent gets **only a credit ID** and the test that flagged it. It decides which read-only lookups to run (credit, rep, account, related credits, ticket), checks whether the ticket really supports the credit, then concludes: supported or not, the risk, a draft finding and a follow-up email to the supervisor. |
| **Why an agent here (and not in planning)** | Each exception needs **different evidence**, gathered across systems, for many items. A credit with a ticket needs a ticket check; a split needs related credits; a terminated rep needs the HR record. Planning was one step (documents in, draft out), so an AI assistant was enough there. |
| **Who** | The **AI agent** gathers evidence and drafts; the **auditor** approves or overrides each conclusion |
| **Controls over the agent** | Blind review first; read-only tools; at most 8 tool calls per credit; temperature 0; a consistency re-run; every tool call logged; checks that quotes, evidence and ticket IDs match the source; API key in Secrets |
| **Status** | Done. v2 run (gpt-oss-120b via Groq, 20 credits): ticket conclusions 20/20 correct, but risk over-rated (18 High); the auditor approved 11 and overrode 9. Prompt v3 fixed the rule errors: risk agreement with the auditor rose from 11 to 16 of 20. Earlier Gemini free-tier runs failed on 503/429 errors, a real availability risk for AI tools. |
| **Real life** | An enterprise model approved by AI governance, connectors to real systems, data-privacy review for customer data, and logging into the workpaper system |

### Step 5 – Reporting and governance
| | |
|---|---|
| **What** | Draft audit observations (condition, criteria, cause, risk, recommendation), Looker Studio dashboard, dollar-quantified business memo, NIST AI RMF one-pager (our AI use + the company's auto-approval model), escalation memo, pilot-to-production note, advisory memo on a proposed auto-approval change (H-1) |
| **Why** | Findings only matter if management understands the risk, the cost and who fixes it |
| **Who** | **Bot / BI** builds the charts; **AI** drafts the memos; the **auditor** edits and owns the conclusions |
| **Pilot** | 174 flagged credits = $31,112 (13.5% of credit dollars), about $124K a year. General ledger: net revenue overstated by $45,508, operating income by $17,722 (Step 3c). 6 draft observations. |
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

## 5. How an AI agent is built

The language model (gpt-oss-120b) is only the **model** (the brain). The **agent** is what we built around it:

| Part | What it is | In this pilot |
|---|---|---|
| Model | The AI that reads and decides | gpt-oss-120b via Groq (off the shelf; companies use existing models rather than building their own) |
| Instructions | Role, rules and how to work | Agent prompt v3: act as an audit investigator, apply POL-CC-014, start with the credit, verify the ticket (`docs/07_investigation_agent_prompt.md`) |
| Tools | Functions the agent may call, each with a description | `get_credit`, `get_rep`, `get_account`, `get_related_credits`, `get_ticket`, all read-only |
| Loop | The model asks for a tool, the code runs it, the result goes back, repeat | `investigate()` in `notebook/03_investigation_agent_groq.ipynb` |
| Output and controls | A fixed answer format plus guardrails | JSON conclusion + finding + email; max 8 calls; logging; consistency and evidence checks |

The AI never touches the data directly. It **asks** for lookups, and the code decides what it is allowed to run, which is why read-only tools are a control.

**Pilot vs. production agent**

| Part | Pilot | Production |
|---|---|---|
| Model | Free API key | Enterprise access (Vertex AI / Azure OpenAI) with a data-privacy agreement |
| Tools | Python lookups on CSV files | Connectors to the data warehouse, ServiceNow and Workday via APIs (often MCP, a common standard for agent tools) |
| Loop | Hand-written | A framework (Google ADK, LangGraph, Copilot Studio) |
| Runs | Colab, by hand | A company server, on a schedule or on demand |
| Access | Read-only by design | A least-privilege service account, approved by security |
| Testing | Answer key, blind review, run twice | An evaluation set, re-tested before every prompt or model change |
| Monitoring | Log file | Dashboards: accuracy, override rate, cost, errors and drift |
| Human review | Excel | A review step in the audit tool |

**Why production is more complex:** messy real data, system integrations and access approvals, privacy reviews for customer data (CPNI), reliability across thousands of cases, governance (owner, model risk review, change control on prompts) and getting auditors to adopt it. The core design (what evidence, which rules, which controls, human review) does not change.

---

## 6. Internal Audit's role in a real AI build

An auditor isn't expected to engineer production agents; data and AI teams do that. Internal Audit's role, and what this pilot shows for each:

| Role | What it means | What we did in this pilot |
|---|---|---|
| **1. Design the use case** | The audit logic: what evidence proves a credit is valid, which policy rules apply, which controls the agent needs | Chose exception triage as the agent use case (and assistants for planning). Defined the 5 evidence lookups an auditor would check. Wrote the policy rules (POL-CC-014) into the instructions. Set the controls: read-only tools, max 8 calls, logging, human override. Planted realistic ticket problems (wrong account, lower approved amount, no credit due) to see whether the agent catches them. |
| **2. Test and validate against auditor judgment** | Don't trust AI or automation output until it's checked against independent work | 21 SQL tests reconciled to the answer key, plus 10 general ledger queries (F01–F07, V6–V8) reconciled to the financial answer key with every exception traced to source. 6 of 6 exceptions reperformed against source data (one suspected false positive confirmed as real). Copilot narrative scored 12 of 15 planted issues, with 0 invented. 19-item review log on the Copilot planning output. Blind review of 20 exceptions before the agent runs. Agent checks: consistency re-run, quote, evidence and ticket-ID checks. |
| **3. Govern it** | Owner, purpose, limits, monitoring and what happens when the AI is wrong (NIST AI RMF: Govern, Map, Measure, Manage) | Versioned prompts with a change history (v1 → v2, with the reason). API key in Secrets, not in the code. Full prompt and tool-call log for reperformance. Every AI-assisted part disclosed in the README. Fictional data only, so no customer PII. *Planned in Step 5:* NIST AI RMF one-pager, Part A (our own AI use). |
| **4. Audit other teams' AI** | Test whether the business's AI and models are controlled | Audited TelcoCo's credit auto-approval model: T12 (auto-approvals outside policy, 8 credits), T13 (a threshold change with no ticket or approver), T12b (193 credits, $4,891.75, approved only because of that unapproved change), T12c (approval rates by region, checked for possible bias). *Planned in Step 5:* NIST AI RMF Part B and an escalation memo (what goes to model risk specialists). |

**In short:** the pilot proves the audit design and controls. Production complexity is in the integrations, data quality and monitoring; Internal Audit partners with the data and AI team on that, and owns the audit logic, validation and governance.

---

## 7. One-line summary
**Automation tests everything, AI speeds up the judgment and writing, and the auditor stays accountable for every conclusion.**
