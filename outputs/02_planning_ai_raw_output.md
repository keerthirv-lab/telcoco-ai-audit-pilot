# A-3 AI Output Retained as Evidence – Planning (Unedited)

| | |
|---|---|
| **Workpaper ref** | A-3 |
| **Engagement** | TelcoCo Billing Credits & Adjustments Audit, Q3 2026 (IA-2026-CC-01) |
| **AI tool / prompt** | Microsoft Copilot; prompts v1 and v2 per A-2 |
| **Status** | **Unedited AI output. Not reviewed and not relied upon.** Retained as evidence of what the AI produced. |
| **Reviewed version** | A-4 ([03_RCM_and_audit_program.md](03_RCM_and_audit_program.md)); corrections listed in A-2 and A-3a |
| **Retained by / date** | Keerthana Veeramreddy, 2026-12-06 |

---

## 1. Key Risks
| Risk ID | Risk Description | Impact | Likelihood |
|---|---|---|---|
| R1 | Credits are issued without valid business justification, resulting in revenue leakage and reduced billing revenue. | High | Medium |
| R2 | Credits are approved above a representative's authorized approval limit, causing unauthorized revenue reductions. | High | Medium |
| R3 | Credits exceeding an approver's limit are not approved by a different L3/L4 supervisor before posting. | High | Medium |
| R4 | The auto-approval model incorrectly approves ineligible credits due to incorrect threshold settings or model operation, resulting in revenue leakage. | High | Medium |
| R5 | Unauthorized changes to the auto-approval model threshold occur without a change ticket and approver, causing excessive automated approvals. | High | Low |
| R6 | Billing system approval limits do not align with policy maximums by job level, allowing excessive approval authority. | High | Medium |
| R7 | Terminated representatives retain billing system access after leaving the company and continue entering or approving credits. | High | Low |
| R8 | Segregation of duties is ineffective, allowing a user to enter and approve credits beyond intended authority levels. | High | Medium |
| R9 | Reps issue credits to their own or related accounts, resulting in fraud or abuse. | High | Medium |
| R10 | Credits are issued on closed accounts contrary to policy, creating invalid transactions and control breaches. | Medium | Medium |
| R11 | GOODWILL credits are processed without a valid customer ticket reference, reducing audit trail integrity and enabling inappropriate credits. | Medium | Medium |
| R12 | Incorrect credits are not properly reversed or linked to original transactions, causing inaccurate billing adjustments and reporting. | Medium | Medium |

## 2. Risk and Control Matrix (RCM)
| Risk ID | Risk | Control ID | Control Description | Control Type | Manual / Automated | Frequency | Control Owner |
|---|---|---|---|---|---|---|---|
| R1 | Unsupported credits causing revenue leakage | C1 | Billing system requires entry of a reason code before credit submission. | Preventive | Automated | Per transaction | Customer Care Rep |
| R2 | Approval above authorized limits | C2 | Billing system approval limits are assigned based on job level. | Preventive | Automated | Continuous | IT |
| R3 | Missing secondary approval for credits above limit | C3 | Credits above a rep's approval limit require approval by a different L3/L4 supervisor before posting. | Preventive | Automated/Workflow | Per transaction | Supervisor |
| R4 | Ineligible auto-approved credits | C4 | Auto-approval occurs only when amount ≤ $50 and model score meets or exceeds approved threshold. | Preventive | Automated | Per transaction | System |
| R5 | Unauthorized model threshold changes | C5 | Changes to auto-approval thresholds require a change ticket and approver. | Preventive | Manual / Automated | Per change | IT |
| R6 | Excessive approval authority | C6 | IT establishes approval limits according to policy maximums (L1 $100, L2 $250, L3 $500, L4 $1,000). | Preventive | Automated | Upon setup/change | IT |
| R7 | Access retained after termination | C7 | HR notifies IT when a rep leaves so billing system access can be removed. | Preventive | Manual | Upon termination | HR / IT |
| R8 | Segregation of duties breakdown | C8 | Approval above a user's limit must be performed by a different supervisor. | Preventive | Automated/Workflow | Per transaction | Supervisor |
| R9 | Credits to own or related accounts | C9 | Policy prohibits reps from issuing credits to their own or related accounts. | Preventive | Manual | Per transaction | Customer Care Rep |
| R10 | Credits on closed accounts | C10 | Policy prohibits issuance of credits on closed accounts. | Preventive | Manual | Per transaction | Customer Care Rep |
| R11 | Missing support for GOODWILL credits | C11 | GOODWILL credits must reference a customer ticket. | Preventive | Manual / Automated | Per transaction | Customer Care Rep |
| R12 | Improper reversals and re-issuance | C12 | Reversals are linked to original credits and re-issued transactions reference the original credit. | Detective/Preventive | Manual / Automated | Per transaction | Customer Care Rep |
| R1, R9, R10, R11 | Inappropriate credits not detected timely | C13 | Supervisors review monthly reports of credits issued by their teams. | Detective | Manual | Monthly | Supervisor |
| R1, R4 | Excessive credit activity affects financial results | C14 | Finance reviews total monthly credits against budget. | Detective | Manual | Monthly | Finance |

## 3. Audit Program
| Control ID | Test Objective | Test Procedure | Data Needed | Data Analytics Possible |
|---|---|---|---|---|
| C1 | Verify all credits contain a reason code. | Obtain population of credits and identify records with blank or invalid reason codes. | Credit transaction file, reason codes | Yes |
| C2 | Verify approval limits are assigned according to user role. | Compare configured user approval limits to assigned job levels. | User access listing, approval limit table, HR job level data | Yes |
| C3 | Verify credits above approver limits received required secondary approval. | Test transactions exceeding user limits and confirm approval by a different L3/L4 supervisor before posting. | Credit transactions, approval workflow logs, user hierarchy | Yes |
| C4 | Verify auto-approved credits met auto-approval criteria. | Recalculate eligibility and identify auto-approved credits exceeding $50 or below threshold. | Auto-approved credits, model scores, threshold configuration | Yes |
| C5 | Verify threshold changes were properly authorized. | Inspect change records and confirm existence of change ticket and approver evidence. | Change tickets, configuration change logs | Yes |
| C6 | Verify configured approval limits do not exceed policy maximums. | Compare current limits to policy amounts by level. | Approval limit configuration, user job levels | Yes |
| C7 | Verify terminated users had access removed timely. | Select terminated employees and verify removal of billing-system access. | HR termination records, user access listing, access logs | Yes |
| C8 | Verify segregation of duties is maintained in approval workflow. | Analyze workflow records for instances where the same user entered and improperly approved transactions requiring independent approval. | Transaction logs, workflow approvals, user IDs | Yes |
| C9 | Verify reps did not issue credits to own or related accounts. | Compare employee accounts and related-account listings to credited accounts and investigate matches. | Employee account master, credit transactions | Yes |
| C10 | Verify credits were not issued on closed accounts. | Identify credits posted to accounts with closed status. | Account status file, credit transactions | Yes |
| C11 | Verify GOODWILL credits contain customer ticket references. | Test all GOODWILL credits for populated and valid ticket identifiers. | Credit transactions, customer ticket data | Yes |
| C12 | Verify reversals are linked to original credits. | Sample reversals and confirm reference to original transaction; identify unmatched reversals through analytics. | Reversal transactions, original credits | Yes |
| C13 | Verify supervisory monitoring occurs monthly. | Inspect monthly reports and evidence of supervisory review. | Monthly credit reports, review sign-offs | No |
| C14 | Verify Finance performs monthly budget review. | Review evidence that monthly credit totals were compared to budget. | Finance review reports, budget reports | No |

## 4. Scope Memo
**Operational Audit Scope Memo – TelcoCo – Billing Credits & Adjustments Process**

**Objective:** To assess the design and operating effectiveness of controls over the Billing Credits & Adjustments process and determine whether credits are properly authorized, supported, processed, monitored, and recorded in accordance with established policies and system controls.

**Scope**
- Period Under Review: 1 July 2026 through 30 September 2026 (Q3 2026)
- Processes In Scope: Customer credit request initiation; Credit entry and processing; Auto-approval workflow; Manual approval workflow; Credit reversals and re-issuance; Monitoring and reporting activities; User access and approval-limit administration; Auto-approval model change management
- Systems In Scope: Billing system; Auto-approval model; HR system (for employee status impacting access removal)

**Out of Scope:** Customer billing calculation processes; Revenue recognition processes; Customer service operations unrelated to billing credits and adjustments; Activities occurring outside the period under review

**Audit Approach:** The audit will adopt a risk-based methodology consistent with the IIA Global Internal Audit Standards. Audit procedures will include: Process walkthroughs; Control design assessment; Operating effectiveness testing; Full-population data analytics where data is available; Targeted sampling where documentary evidence is required; Inspection of approvals, access records, change-management records, and monitoring reports.

**Key Risks in Scope:** Revenue leakage from unsupported or excessive credits; Fraudulent credits issued to employee-owned or related accounts; Credits approved outside authorized approval limits; Failure of independent approval requirements; Unauthorized access by terminated personnel; Incorrect approval-limit configuration; Unauthorized changes to auto-approval threshold settings; Auto-approved transactions that do not meet established criteria; Credits issued on closed accounts; Inadequate documentation of GOODWILL credits; Incomplete reversal processing and transaction traceability; Ineffective management monitoring of credit activity.

**Standards Followed:** This engagement will be planned and performed in accordance with the Institute of Internal Auditors (IIA) Global Internal Audit Standards, applying a risk-based approach focused on governance, risk management, and control processes. Testing will emphasize the adequacy of control design, operating effectiveness, reliability of automated controls, segregation of duties, access management, change management, and monitoring controls. No assumptions were required beyond the facts stated in the process narrative.

---

# Prompt v2 – Follow-up (unedited output)

**Prompt v2:** "add control gaps and recommendations"  |  **Date:** 2026-12-06

## 5. Control Gaps and Recommendations
| Gap ID | Risk Area | Existing Control Environment | Control Gap Identified | Risk Rating | Recommendation |
|---|---|---|---|---|---|
| G1 | Own/Related Account Fraud | Policy states reps must not issue credits to their own or related accounts. | No detective or preventive control is described to identify violations of the policy. Reliance is solely on employee compliance. | High | Implement an automated comparison of employee/related accounts against credited accounts and generate exception reports for management review. |
| G2 | Credits on Closed Accounts | Policy prohibits credits on closed accounts. | No system validation is described to prevent credits from being entered on closed accounts. | High | Configure the billing system to automatically block credit creation on closed accounts or require documented management override. |
| G3 | Free-Text Justification Quality | System requires reason codes and justification entry. | No review is described to assess whether justifications adequately support credits. | Medium | Establish supervisory review of high-risk credit types, large-dollar credits, and credits with generic or incomplete justifications. |
| G4 | Auto-Approval Model Governance | Threshold changes require a change ticket and approver. | No periodic validation or effectiveness review of the auto-approval model is described. | High | Perform periodic model performance reviews, including false positive/false negative analysis and trend monitoring of auto-approved credits. |
| G5 | Auto-Approval Threshold Monitoring | Change management exists for threshold updates. | No independent monitoring is described to detect unauthorized threshold changes or configuration drift. | Medium | Implement periodic configuration reviews comparing production settings to approved change records. |
| G6 | User Access Reviews | HR notifies IT upon termination. | No periodic user access recertification process is described for active users. | High | Require quarterly user access reviews by business management and IT to validate access rights and approval authorities. |
| G7 | Segregation of Duties | Workflow requires higher-level approval above limits. | No monitoring control is described to identify SoD conflicts or excessive privileges within the billing system. | High | Perform periodic SoD analysis to identify users with incompatible capabilities and review exceptions. |
| G8 | Approval Limit Administration | IT sets approval limits according to job level. | No periodic review of configured approval limits is described. | Medium | Establish quarterly reviews of approval limits against HR job-level information and policy requirements. |
| G9 | Reversal Monitoring | Process requires reversals to be linked to original credits. | No monitoring is described to identify unusual reversal activity or unmatched reversals. | Medium | Develop exception reporting for reversals lacking linked original transactions and for excessive reversal patterns by user. |
| G10 | Monitoring by Supervisors | Supervisors receive monthly reports. | Narrative does not indicate documented review, investigation, or sign-off procedures. | Medium | Require documented evidence of review, investigation of unusual trends, and management sign-off retention. |
| G11 | Finance Monitoring | Finance compares monthly credits to budget. | Review is at an aggregated level and may not identify fraudulent or improper individual credits. | Medium | Supplement budget reviews with transaction-level analytics focused on unusual users, reason codes, and account activity. |
| G12 | GOODWILL Credits | GOODWILL credits require ticket references. | No validation is described to confirm the referenced ticket exists and is valid. | Medium | Configure system validation to verify ticket IDs against the customer ticket database before approval or posting. |

## Auditor's Overall Control Design Observations
| Theme | Assessment |
|---|---|
| Revenue Leakage Controls | Moderate. Core approval controls exist, but monitoring of unusual credit activity and fraud indicators could be strengthened. |
| Authorization Controls | Moderate to Strong. Approval limits and escalation requirements are defined; periodic review controls are not described. |
| Access Management | Moderate. Termination control exists, but periodic access reviews are not described. |
| Segregation of Duties | Moderate. Workflow segregation exists for higher-value approvals, but no SoD monitoring control is described. |
| Change Management | Moderate. Change authorization exists for model threshold modifications; independent verification and periodic reviews are not described. |
| Auto-Approval Governance | Moderate to Weak. Transaction-level criteria are defined, but model performance monitoring, validation, and ongoing governance controls are not described. |
| Management Monitoring | Moderate. Supervisory and Finance reviews exist, but evidence of review procedures and follow-up activities is not described. |

**Potential High-Risk Audit Findings (if testing confirms deficiencies):** Inadequate Monitoring of Employee-Related Account Credits; Lack of Periodic User Access Recertification; Insufficient Governance Over Auto-Approval Model Performance; Absence of System Controls Preventing Credits on Closed Accounts; Insufficient Review of Approval Limit Configuration; Lack of Segregation-of-Duties Monitoring; Inadequate Documentation and Evidence of Supervisory Review; Weak Validation of GOODWILL Credit Supporting Documentation.

"These additions would be consistent with a senior internal auditor's risk-based assessment under the IIA Global Internal Audit Standards and provide a stronger basis for audit observations and recommendations."
