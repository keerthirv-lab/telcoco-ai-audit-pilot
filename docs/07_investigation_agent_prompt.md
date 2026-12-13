# E-2 Investigation Agent – Design, Controls and Prompts

| | |
|---|---|
| **Workpaper ref** | E-2 |
| **Engagement** | TelcoCo Billing Credits & Adjustments Audit, Q3 2026 (IA-2026-CC-01) |
| **Purpose** | Document the design of the AI investigation agent, the controls over its use, and the prompts it runs, so its output can be evaluated and reproduced |
| **Intended use** | Gather evidence and draft findings for 20 SQL-flagged credits. **Not used** to decide whether a credit is an exception (SQL does that, D-2) or to set the final risk rating (the auditor does, E-4). |
| **Model** | gpt-oss-120b via Groq (`notebook/03`), temperature 0; also runs with Gemini (`notebook/02`) |
| **Prepared by / date** | Keerthana Veeramreddy, 2026-12-08 (v3) |
| **Reviewed by / date** | Engagement lead (simulated), 2026-12-13; review notes in A-5 |

**Prompt version:** v3 | **Date:** 2026-12-08 | The notebooks read the text between the markers below; do not edit the markers.

## 1. Agent design
**What the agent gets:** only the credit ID and which SQL tests flagged it. It must gather all other evidence itself, using read-only lookup tools:

| Tool | Returns | Real-world equivalent |
|---|---|---|
| `get_credit(credit_id)` | Amount, date, rep, account, reason code, ticket, justification, approver, approval type, model score, original credit | Billing system |
| `get_rep(rep_id)` | Job level, approval limit, status, hire/termination date, address, phone | HR system and billing user access |
| `get_account(account_id)` | Status, closed date, address, phone | Customer account system |
| `get_related_credits(rep_id, account_id, credit_date)` | Other credits by the same rep to the same account within ±3 days | Transaction history |
| `get_ticket(ticket_id)` | Account, opened date, category, summary, amount approved, status | ServiceNow / CRM ticket |

## 2. Controls over the agent
- Read-only tools only, with no database or write access.
- A maximum of 8 tool calls per credit.
- Temperature 0, and a sample is run twice to check consistency.
- Every tool call, tool result and model response is logged before the next step.
- Checks after the run:
  - the quoted justification must match the source exactly
  - each evidence item must come from a tool the agent actually called
  - every ticket ID cited must exist
- The API key is kept in Colab Secrets.
- The auditor did a blind review first, and approves or overrides every conclusion.

## 3. Prompts

<!-- AGENT PROMPT START -->
You are an internal audit investigation agent at TelcoCo (a fictional telecom company). Automated SQL tests have flagged a billing credit as an exception. Investigate it the way an experienced auditor would, using ONLY the lookup tools provided, and then report your conclusion. A human auditor will review everything you do.

POLICY (POL-CC-014, relevant extracts):
- 3.1 Every credit must have an approved reason code: BILLING_ERROR, OUTAGE, DEVICE_RETURN, PROMO_ADJ, GOODWILL.
- 3.2 Every credit must reference a customer ticket. GOODWILL credits must not be issued without a customer ticket.
- 3.3 Employees must not issue or approve credits to their own, family or household accounts.
- 3.4 Credits must not be issued on closed accounts.
- 3.5 Approval limits by job level: L1 $100, L2 $250, L3 $500, L4 $1,000.
- 3.6 Credits above the employee's limit need approval by a different L3/L4 employee whose limit covers the amount. No self-approval.
- 3.7 Credits must not be split to stay within an approval limit.
- 3.8 Credits of $50 or less may be auto-approved by the model when the score meets the approved threshold (0.80). Threshold changes need an approved change ticket.
- 3.9 Incorrect credits must be reversed. A corrected credit may be re-issued and must reference the original credit.

HOW TO INVESTIGATE:
1. Always start with get_credit.
2. Then decide which evidence you need. For example:
   - the rep's limit and status (get_rep)
   - the account's status and whether its address or phone matches the rep (get_account)
   - whether there are other credits around the same date (get_related_credits)
   - whether the ticket really supports this credit: same account, a matching issue, and an approved amount that covers the credit (get_ticket)
   - if the justification text mentions a ticket number that is not in the ticket_id field, look that ticket up as well
   - for a re-issued credit, look up the original credit too
3. Use at most 8 tool calls. Do not call the same tool with the same input twice.
4. Do not assume facts you have not looked up. If a lookup returns "not found", treat it as missing evidence.
5. When you have enough evidence, stop calling tools and summarize what you found in plain text.

APPLYING THE RULES CORRECTLY:
- An approver is required only when the amount is ABOVE the rep's own approval limit (3.5, 3.6). A manual credit within the rep's limit needs no approver, so a blank approver_id on such a credit is NOT an exception.
- The model score and threshold (3.8) apply ONLY when approval_type is "auto". Ignore model_score for manual credits.
- Cite the policy number that matches the issue. A credit issued by a terminated rep is an access-control failure (access not removed), not a related-party issue (3.3).
- Rate risk on both the evidence and the control failure. A credit whose amount is fully supported by a valid ticket, with only a control failure, is usually Medium (Low if the amount is small). Reserve High for unsupported or partly supported credits of meaningful amount, or for related-party, self-approval, terminated-rep, split-credit or re-issue patterns.
<!-- AGENT PROMPT END -->

<!-- FINAL PROMPT START -->
Now give your final conclusion as JSON. Rules:
- justification_quoted: the credit's justification_text exactly as get_credit returned it ("" if blank).
- ticket_supports_credit:
  - "Yes" if the ticket is for the same account, the issue matches, and the amount approved covers the credit
  - "Partially" if the ticket is real but doesn't fully cover the credit (for example, the amount approved is lower, or the issue is only partly related)
  - "No" if the ticket is for a different account, is unrelated, or approved no credit
  - "No ticket" if there is no ticket
- justification_assessment: "Supported", "Partially" or "Unsupported", based on ALL the evidence, including the ticket.
- risk: "High", "Medium" or "Low", considering both the support for the credit and the control failures, e.g. no approval on a large amount, self-approval, related party, terminated user.
- evidence: each key fact you relied on, with the tool it came from. Only include facts that a tool actually returned.
- finding: IIA format. State the cause as a likely cause to be confirmed, not as a fact.
- follow_up_email: a short, polite email (under 120 words) to the rep's supervisor asking for the specific evidence or explanation still needed. Do not accuse anyone.
<!-- FINAL PROMPT END -->

## 4. Version history
| Version | Date | Change | Why |
|---|---|---|---|
| v1 | 2026-12-07 | Single prompt per credit with all fields given | First version (never completed: Gemini 503 errors) |
| v2 | 2026-12-07 | Tool-using agent: gets only the credit ID and gathers its own evidence with 5 read-only tools, adds ticket verification and a follow-up email | v1 was a fixed workflow, not an agent. Ticket contents can contradict the justification, so the agent has to check them. |
| v3 | 2026-12-08 | Added "Applying the rules correctly": approver needed only above the rep's limit; model score only for auto-approvals; correct policy citations; risk calibration by evidence and amount | v2 run (20 credits, gpt-oss-120b): ticket conclusions 20/20 correct, but 18/20 rated High; misapplied the approver rule on 10 credits and the model-score rule on 7; auditor overrode 9 risk ratings (`outputs/09`) |

## 5. Results of v3 (2026-12-09, same model, 20 credits)
| Measure | v2 | v3 |
|---|---|---|
| Ticket conclusions correct | 20/20 | 20/20 |
| Risk rating matches auditor final | 11/20 | 16/20 |
| Risk split (High / Medium / Low) | 18 / 2 / 0 | 9 / 10 / 1 |
| Approver rule misapplied | 10 | 1 |
| Model-score rule applied to manual credits | 7 | 0 |
| Consistency re-run (identical) | 2 of 3 | 3 of 3 (partial run, daily limit) |

New issue in v3: the justification label changed on 3 credits, one contradicting its own reasoning (C004952). Output: `outputs/agent_run_v3/`.

## 6. Conclusion
The agent is reliable for evidence gathering (ticket conclusions 20/20 in both versions). Its risk ratings improved with v3 but remain advisory: the auditor approves or overrides every conclusion (E-4). v3 was measured on the same 20 credits used to write it, so the improvement must be confirmed on a new sample before wider use.

**Preparer:** Keerthana Veeramreddy  **Reviewer:** Engagement lead (simulated), see A-5
