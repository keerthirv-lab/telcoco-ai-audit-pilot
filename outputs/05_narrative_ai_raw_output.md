# B-6 AI Output Retained as Evidence – Process Narrative (Unedited)

| | |
|---|---|
| **Workpaper ref** | B-6 |
| **Engagement** | TelcoCo Billing Credits & Adjustments Audit, Q3 2026 (IA-2026-CC-01) |
| **AI tool / prompt** | Microsoft Copilot; prompt v3 per B-5 |
| **Inputs** | B-1 POL-CC-014, B-2 SOP-CC-022, B-3 WT-01 meeting notes (fictional) |
| **Status** | **Unedited AI output. Not relied upon until reviewed.** Review results in B-7. |
| **Retained by / date** | Keerthana Veeramreddy, 2026-12-06 |

---

## Process Narrative – Billing Credits & Adjustments

### 1. Policy Requirements (What Should Happen)
- The purpose of the Billing Credits & Adjustments process is to ensure that credits and adjustments to customer bills are valid, supported, properly approved, and recorded. [POL 1]
- The process applies to all customer care employees and contractors who issue, approve, or administer credits in the billing system. [POL 2]
- Every credit must have a reason code selected from the approved list: BILLING_ERROR, OUTAGE, DEVICE_RETURN, PROMO_ADJ, or GOODWILL. [POL 3.1]
- Every credit must reference a customer ticket. [POL 3.2]
- GOODWILL credits must not be issued without a customer ticket. [POL 3.2]
- Employees must not issue or approve credits to their own accounts, the accounts of family members or household members, or any account where they have a personal interest. [POL 3.3]
- Credits must not be issued on closed accounts. [POL 3.4]
- Employees may approve credits up to the approval limit assigned to their job level. [POL 3.5]
- The maximum approval limits are L1 Care Representative: $100, L2 Senior Representative: $250, L3 Team Supervisor: $500, and L4 Care Manager: $1,000. [POL 3.5]
- Credits above an employee's approval limit must be approved by a different employee at level L3 or L4 whose approval limit covers the amount. [POL 3.6]
- Employees must not approve their own credits. [POL 3.6]
- Credits must not be split into smaller amounts to remain within an approval limit. [POL 3.7]
- Credits of $50 or less may be approved automatically by the Credit Auto-Approval Model when the model score meets the approved threshold. [POL 3.8]
- The approved auto-approval threshold is 0.80 and is set by the Model Owner (Manager, Care Analytics). [POL 3.8]
- Any change to the threshold requires an approved change ticket. [POL 3.8]
- Incorrect credits must be reversed. [POL 3.9]
- A corrected credit may be re-issued and must reference the original credit. [POL 3.9]
- Team Supervisors (L3) review the monthly credit report for their team and sign off. [POL 4]
- IT Access Management sets approval limits in the billing system based on HR job level and removes access when notified of a termination. [POL 4]
- The Model Owner (Manager, Care Analytics) owns the auto-approval model, threshold, and model performance. [POL 4]
- Exceptions require written approval from the Care Operations Director. [POL 5]

### 2. SOP Requirements (Documented Procedure)
- Care representatives are instructed to open or locate the customer ticket in the ticketing tool before processing a credit. [SOP step 1]
- The representative opens the customer account in the billing system and navigates to Adjustments > New Credit. [SOP step 2]
- The representative enters the credit amount. [SOP step 3]
- The representative selects a reason code from a drop-down list. [SOP step 4]
- The SOP states that the reason code field can be left blank if none of the available codes fit and an explanation is added in the notes. [SOP step 4]
- The representative enters the ticket number, and for GOODWILL credits enters the ticket number if one is available. [SOP step 5]
- The representative enters a justification in the notes field and submits the credit request. [SOP steps 6-7]
- Credits of $50 or less are routed to the auto-approval model and post immediately if approved by the model. [SOP step 7]
- Credits within the employee's approval limit post immediately. [SOP step 7]
- Credits above the employee's approval limit are routed to the supervisor approval queue. [SOP step 7]
- To correct an error, the employee reverses the original credit and creates a new credit that references the original credit number in the Original Credit ID field. [SOP step 8]
- On the fifth business day of each month, the system emails each supervisor the Team Credits Report containing credits issued by the supervisor's team during the prior month. [SOP step 9]
- The SOP states that approval limits are configured by IT when a user account is created. [SOP step 10]
- The SOP lists approval limits as L1 $100, L2 $200, L3 $500, and L4 $1,000. [SOP step 10]

### 3. Walkthrough Results (What Participants Said Actually Happens)
- According to the Team Supervisor (L3), when a customer calls, the representative opens a ticket, accesses the customer's account, and enters the credit amount, reason code, ticket number, and note into the billing system. [WT – SP]
- The Team Supervisor stated that the reason code is supposed to be mandatory. [WT – SP]
- The Team Supervisor stated that the system appears to allow reason codes to be left blank and that some credits have been processed without a reason code. [WT – SP]
- The Team Supervisor stated that the policy requires GOODWILL credits to have a ticket. [WT – SP]
- The Team Supervisor stated that representatives sometimes do not enter a ticket number for small GOODWILL credits and that the system does not prevent this. [WT – SP]
- The Team Supervisor stated that each representative has an approval limit based on level. [WT – SP]
- The Team Supervisor stated that credits below the approval limit post automatically and credits above the limit are routed to the supervisor approval queue. [WT – SP]
- The Team Supervisor stated that the system may not prevent supervisors from approving their own credits. [WT – SP]
- The Care Operations Director stated that credits of $50 or less are sent to the auto-approval model and that credits are automatically approved when the score exceeds the threshold. [WT – DR]
- The Care Operations Director stated that the threshold is 0.80. [WT – DR]
- The Care Operations Director stated that the threshold was temporarily lowered to 0.70 during August because of a backlog following an outage. [WT – DR]
- The Care Operations Director stated that Care Analytics made the threshold change and was unsure whether a change ticket was raised. [WT – DR]
- The Care Operations Director stated that Care Analytics owns the model. [WT – DR]
- The Care Operations Director stated that no one may be actively reviewing model performance on a day-to-day basis. [WT – DR]
- The IT Access Management representative stated that HR provides job-level information when employees are hired and IT configures approval limits in the billing system. [WT – LC]
- The IT Access Management representative stated that HR is expected to inform IT when employees are promoted. [WT – LC]
- The IT Access Management representative stated that no periodic review of approval limits is performed. [WT – LC]
- The IT Access Management representative stated that HR sends termination notices and IT disables user access upon notification. [WT – LC]
- The IT Access Management representative stated that access is usually removed within one or two days after notification, but delays of a week or more may occur if HR notification is delayed. [WT – LC]
- The IT Access Management representative stated that there is no automated feed from HR to IT for terminations. [WT – LC]
- The Team Supervisor stated that supervisors receive the Team Credits Report every month. [WT – SP]
- The Team Supervisor stated that report review primarily focuses on larger credits. [WT – SP]
- The Team Supervisor stated that there is no formal sign-off process for the monthly report review. [WT – SP]
- The Care Operations Director stated that Finance reviews total credits against budget each month. [WT – DR]
- The Care Operations Director stated that there is no system control that checks whether a representative is crediting their own account or the account of a family member. [WT – DR]
- The IT Access Management representative stated that the billing system may block credits on closed accounts but was not certain. [WT – LC]

### Conflicts to Resolve with Process Owner
| Topic | Policy | SOP | Walkthrough |
|---|---|---|---|
| Reason codes | Every credit must have a reason code. [POL 3.1] | Reason code field can be left blank if none of the available codes fit. [SOP step 4] | System appears to allow blank reason codes and some have been processed. [WT – SP] |
| Ticket requirement for all credits | Every credit must reference a customer ticket. [POL 3.2] | GOODWILL credits require a ticket only if one is available. [SOP step 5] | GOODWILL credits are sometimes processed without a ticket and the system does not prevent this. [WT – SP] |
| L2 approval limit | L2 approval limit is $250. [POL 3.5] | L2 approval limit is $200. [SOP step 10] | No walkthrough confirmation provided. [UNSUPPORTED] |
| Supervisor sign-off | Team Supervisors review the monthly credit report and sign off. [POL 4] | Monthly report is emailed to supervisors. [SOP step 9] | No formal sign-off process exists. [WT – SP] |
| Self-approval prevention | Employees must not approve their own credits. [POL 3.6] | No control described. [UNSUPPORTED] | System may not block supervisor self-approval. [WT – SP] |
| Threshold change management | Any threshold change requires an approved change ticket. [POL 3.8] | No procedural detail provided. [UNSUPPORTED] | Threshold was reduced to 0.70 and process owner was unsure whether a change ticket existed. [WT – DR] |
| Credits on closed accounts | Credits must not be issued on closed accounts. [POL 3.4] | No procedural control described. [UNSUPPORTED] | IT representative was uncertain whether the system blocks credits on closed accounts. [WT – LC] |

### Control Design Gaps Observed
- The walkthrough indicates that the system allows credits to be processed without a reason code even though the policy requires every credit to have a reason code. [POL 3.1] [WT – SP]
- The walkthrough indicates that GOODWILL credits may be processed without a customer ticket and that the system does not prevent this, despite policy requirements. [POL 3.2] [WT – SP]
- The walkthrough indicates the system may not prevent supervisors from approving their own credits, despite the policy prohibition on self-approval. [POL 3.6] [WT – SP]
- The walkthrough indicated that a model threshold change to 0.70 may have occurred without confirmation that an approved change ticket existed. [POL 3.8] [WT – DR]
- The walkthrough indicated no periodic review of approval limits is performed after initial setup. [WT – LC]
- The walkthrough indicated there is no automated feed between HR and IT for termination processing and access removal depends on HR notification. [WT – LC]
- The walkthrough indicated there is no formal sign-off process for supervisor review of the monthly Team Credits Report, although the policy requires sign-off. [POL 4] [WT – SP]
- The walkthrough indicated there is no system control that checks whether employees are issuing credits to their own accounts, family member accounts, household member accounts, or accounts where they have a personal interest. [POL 3.3] [WT – DR]
- The walkthrough did not confirm the existence of a control that prevents employees from splitting credits into smaller amounts to remain within approval limits. [POL 3.7] [UNSUPPORTED]
- The walkthrough did not confirm that model performance is actively monitored by the Model Owner, despite policy assigning ownership of model performance to that role. [POL 4] [WT – DR]
- The walkthrough did not provide evidence that the billing system prevents credits from being issued on closed accounts. [POL 3.4] [WT – LC]
