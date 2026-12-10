# F-2 Draft Audit Observations – Customer Credits (Q3 2026)

| | |
|---|---|
| **Workpaper ref** | F-2 |
| **Engagement** | TelcoCo Billing Credits & Adjustments Audit (IA-2026-CC-01) |
| **Status** | DRAFT – for engagement lead review |
| **Audit Area** | Customer Credits and Adjustments |
| **Audit Period** | July 1, 2026 – September 30, 2026 |
| **Population** | 5,074 credits; full-population testing performed using SQL |
| **Supporting workpapers** | B-4 walkthrough; D-2 test results; D-3 reperformance; D-4 efficiency analytics; E-5 AI risk assessment; G-1 issue tracker |
| **Prepared by / date** | Keerthana Veeramreddy, 2026-12-09 |
| **Reviewed by / date** | ______ |

*(Fictional company and data – audit training project.)*

## Summary of Results
Internal Audit performed full-population testing of customer credits issued during Q3 2026. Testing identified 174 credits totaling **$31,111.65 (13.5% of total credit dollars)** that did not comply with the Customer Credit Policy (POL-CC-014). Observations 1–3 address the most significant control exceptions. Observation 4 addresses process effectiveness (D-4). Root causes are based on the process walkthrough (WT-01) and are pending confirmation by management.

---

## Observation 1 – Unauthorized Change to Auto-Approval Model Threshold
**Rating:** High

| | |
|---|---|
| **Condition** | We noted that on August 20, 2026, the auto-approval model threshold was lowered from 0.80 to 0.70 (change MC002) without a supporting change ticket or documented approval. The threshold was restored to 0.80 on September 18, 2026. During this period, 193 credits totaling **$4,891.75** were auto-approved that would not have met the approved 0.80 threshold. |
| **Criteria** | Customer Credit Policy POL-CC-014, Section 3.8, requires that any change to the auto-approval threshold be supported by an approved change ticket. |
| **Cause** | Per walkthrough with the Care Operations Director, the threshold was temporarily lowered by Care Analytics to address a backlog following a system outage. The system does not require an approved change ticket before configuration changes are applied. |
| **Risk / Impact** | Unapproved changes to automated approval logic increase the risk of credits being issued without appropriate review. Management's monitoring controls did not detect the change; it was identified through audit testing. |
| **Recommendation** | Management should (1) enforce change management requirements for all model configuration changes, including documented approval prior to implementation; (2) implement automated alerts for threshold changes; and (3) review the 193 credits approved during the affected period to determine whether any should be recovered. |
| **Management Action Plan** | To be provided by process owner (status in G-1). |
| **Action Owner / Target Date** | TBD / TBD |

## Observation 2 – Credits Approved Outside Established Approval Authority
**Rating:** High

| | |
|---|---|
| **Condition** | Audit testing identified 15 credits totaling **$7,554.81** that exceeded the issuing representative's approval limit without evidence of supervisor approval. In addition, 7 credits totaling **$6,346.19** were approved by the same individual who issued them. |
| **Criteria** | POL-CC-014, Sections 3.5–3.6, require that credits exceeding a representative's limit be approved by a separate L3/L4 approver, and that employees not approve credits they have issued. |
| **Cause** | Per walkthrough with the Team Supervisor, the billing system does not prevent self-approval. Per walkthrough with IT Access Management, approval limits are not subject to periodic review. |
| **Risk / Impact** | Credits totaling up to **$13,901.00** were issued without independent review, increasing the risk of unauthorized or erroneous credits going undetected. |
| **Recommendation** | Management should (1) configure system controls to prevent self-approval and block posting of credits above the issuer's limit without secondary approval; and (2) implement a periodic (e.g., quarterly) review of user approval limits. |
| **Management Action Plan** | To be provided by process owner (status in G-1). |
| **Action Owner / Target Date** | TBD / TBD |

## Observation 3 – GOODWILL Credits Issued Without a Customer Ticket
**Rating:** Medium

| | |
|---|---|
| **Condition** | We noted that 116 GOODWILL credits totaling **$19,867.63** were issued without an associated customer ticket. |
| **Criteria** | POL-CC-014, Section 3.2, requires that GOODWILL credits be supported by a customer ticket. |
| **Cause** | Per walkthrough with the Team Supervisor, tickets were not consistently created during high-volume periods, and the billing system does not require a ticket number before a GOODWILL credit can be posted. |
| **Risk / Impact** | Without supporting documentation, management cannot validate that these credits were appropriate, increasing the risk of revenue leakage. |
| **Recommendation** | Management should (1) configure the billing system to require a ticket number before a GOODWILL credit can be posted; and (2) implement a monthly supervisory review of a sample of GOODWILL credits. |
| **Management Action Plan** | To be provided by process owner (status in G-1). |
| **Action Owner / Target Date** | TBD / TBD |

## Observation 4 – Recurring Billing-Error Credits Not Analysed by Root Cause
**Rating:** Medium (process effectiveness)

| | |
|---|---|
| **Condition** | BILLING_ERROR credits totaled **$56,765.99 (24.7% of credit dollars)** in Q3 2026. **267 accounts** received two or more billing-error credits in the quarter, totaling **$27,987.07**. GOODWILL, a discretionary category, was the largest driver at $73,300.56 (31.9%). Management does not analyse credits by reason code or root cause. |
| **Criteria** | Credits for billing errors should lead to correction of the underlying billing defect so the same customers are not repeatedly affected; credit spend should be monitored by driver, not only in total (good practice for operational effectiveness). |
| **Cause** | Per walkthrough, monitoring focuses on compliance and totals: supervisors review mainly large credits, and Finance compares total credits with budget. No process links billing-error credits to defect correction. |
| **Risk / Impact** | Recurring billing defects generate avoidable credits, repeat customer contacts and handling cost, and the cost is not visible to management. |
| **Recommendation** | Management should (1) produce a monthly credit report by reason code and repeat account; (2) route repeat billing-error accounts to Billing Operations for defect correction; and (3) set targets for GOODWILL spend with monthly review. |
| **Management Action Plan** | To be provided by process owner (status in G-1, ISS-04). |
| **Action Owner / Target Date** | TBD / TBD |

---
*Note: A single credit may be reported under more than one exception; therefore, dollar amounts across observations are not additive. Observation ratings and management action plans will be finalized with the engagement lead and process owners.*

**Preparer:** ______  **Reviewer:** ______
