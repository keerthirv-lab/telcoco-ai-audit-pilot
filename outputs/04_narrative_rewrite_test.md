# B-8 AI Narrative Rewrite Test – Control Criteria Dropped or Invented

| | |
|---|---|
| **Workpaper ref** | B-8 |
| **Engagement** | TelcoCo Billing Credits & Adjustments Audit, Q3 2026 (IA-2026-CC-01) |
| **Objective** | Determine whether an AI rewrite of a process narrative keeps every control criterion needed for testing |
| **AI tool** | Microsoft Copilot |
| **Input** | A-1 Preliminary process narrative |
| **Procedure** | Two prompts ("concise" and "full"). Each output compared line by line with A-1 for dropped, blurred or invented content. |
| **Prepared by / date** | Keerthana Veeramreddy, 2026-12-06 |
| **Reviewed by / date** | Engagement lead (simulated), 2026-12-13; review notes in A-5 |

## 1. Prompt A: "concise"
**Output (unedited):**
> Customer care representatives issue credits and adjustments in the billing system to resolve customer billing issues. The representative enters the credit amount, reason code, ticket reference (where applicable), and justification.
>
> Representatives may approve credits up to their assigned approval limits. Credits exceeding those limits require approval by a different supervisor before posting. Certain low-value credits may be automatically approved by the system when predefined criteria are met.
>
> Approved credits are applied to the customer's next bill. Supervisors review monthly reports of credits issued by their teams, and Finance reviews total monthly credits against budget.

**Auditor review:** Dropped 6 control criteria: auto-approval rule (≤ $50, score ≥ 0.80); L3/L4 approver level; policy max limits by level; change ticket for threshold changes; HR→IT termination notice; policies (reason code, GOODWILL ticket, no related-party, no closed accounts); reversals/re-issues. About half the audit tests would lose their criteria.

## 2. Prompt B: "full"
**Output (unedited):**
> The Billing Credits & Adjustments process is used to correct customer billing issues and provide account credits where appropriate. Customer care representatives may issue credits for billing errors, service outages, device returns, missed promotions, or goodwill adjustments.
>
> When a customer contacts Customer Care, the representative reviews the account, opens a customer ticket, and enters the credit request into the billing system. The representative records the credit amount, applicable reason code, ticket reference, and supporting justification. Policy requires all credits to include a reason code, GOODWILL credits to reference a customer ticket, and credits to be issued only on active customer accounts.
>
> For low-value transactions, the billing system uses an automated approval model. Credits are automatically approved only when the credit amount is $50 or less and the model score meets or exceeds the configured approval threshold. Requests that do not meet these criteria are routed for manual approval.
>
> Representatives may approve credits up to their assigned approval limits. Approval limits are based on job level and are configured in the billing system by IT. Credits exceeding a representative's approval authority require approval by a different supervisor at the appropriate level before the credit can be posted. Once approved, credits are applied to the customer's next bill.
>
> If an incorrect credit is issued, the transaction is reversed and, when necessary, a corrected credit is re-issued with reference to the original transaction.
>
> User access and approval authorities are administered within the billing system. IT assigns approval limits based on employee job level, and HR notifies IT when employees leave the organization so billing system access can be removed. Changes to the auto-approval model threshold require a change ticket and approval before implementation.
>
> As a monitoring control, supervisors receive monthly reports of credits issued by employees within their teams and review activity for reasonableness and unusual trends. Finance also reviews total monthly credits against budget to identify significant variances and monitor the overall level of credit activity.

**Auditor review:**
| # | Type | Issue |
|---|---|---|
| 1 | Dropped | Policy prohibiting credits to own/related accounts (main fraud risk, test T03) |
| 2 | Blurred | 0.80 threshold → "configured approval threshold" (T12 criteria lost) |
| 3 | Dropped | Policy max limits L1 $100 / L2 $250 / L3 $500 / L4 $1,000 (T11) |
| 4 | Blurred | "L3/L4 supervisor" → "supervisor at the appropriate level" |
| 5 | **Invented** | Supervisors "review activity for reasonableness and unusual trends"; Finance "identify significant variances". The source only says they receive/compare reports. This overstates the monitoring control. |

## 3. Conclusion
Rewriting a narrative with AI is not neutral. "Concise" removed control criteria. "Full" restored most of them but silently dropped the fraud rule and invented review steps that make a control look stronger. Every AI-rewritten narrative must be compared line by line against the source before use. The source narrative (A-1) remains the authoritative version.

**Preparer:** Keerthana Veeramreddy  **Reviewer:** Engagement lead (simulated), see A-5
