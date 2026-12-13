# F-2 Draft Audit Observations – Customer Credits (Q3 2026)

| | |
|---|---|
| **Workpaper ref** | F-2 |
| **Engagement** | TelcoCo Billing Credits & Adjustments Audit (IA-2026-CC-01) |
| **Status** | DRAFT – for engagement lead review |
| **Audit Area** | Customer Credits and Adjustments |
| **Audit Period** | July 1, 2026 – September 30, 2026 |
| **Population** | 5,074 credits and the related general ledger entries (110 entries); full-population testing performed using SQL |
| **Supporting workpapers** | B-4 and B-11 walkthroughs; D-2 test results; D-3 reperformance; D-4 efficiency analytics; D-5 financial testing; E-5 AI risk assessment; G-1 issue tracker |
| **Prepared by / date** | Keerthana Veeramreddy, 2026-12-09; Observations 5–6 and mitigating factors added 2026-12-12 |
| **Reviewed by / date** | Engagement lead (simulated), 2026-12-13; review notes in A-5 |

*(Fictional company and data – audit training project.)*

## Summary of Results
Internal Audit performed full-population testing of customer credits issued during Q3 2026. Testing identified 174 credits totaling **$31,111.65 (13.5% of total credit dollars)** that did not comply with the Customer Credit Policy (POL-CC-014). Observations 1–3 address the most significant control exceptions. Observation 4 addresses process effectiveness (D-4). Observations 5–6 address the recording of credits in the general ledger (D-5): Q3 net revenue is overstated by **$45,508.09** and operating income by **$17,721.94**. Root causes are based on the process walkthroughs (WT-01 for the credit process, B-11 for the general ledger) and are pending confirmation by management.

---

## Observation 1 – Unauthorized Change to Auto-Approval Model Threshold
**Rating:** High

| | |
|---|---|
| **RCM ref (A-4)** | R12 / C10 (model change management); R13 design gap (no model monitoring or owner) |
| **Condition** | We noted that on August 20, 2026, the auto-approval model threshold was lowered from 0.80 to 0.70 (change MC002) without a supporting change ticket or documented approval. The threshold was restored to 0.80 on September 18, 2026. During this period, 193 credits totaling **$4,891.75** were auto-approved that would not have met the approved 0.80 threshold. |
| **Criteria** | Customer Credit Policy POL-CC-014, Section 3.8, requires that any change to the auto-approval threshold be supported by an approved change ticket. |
| **Cause** | Per walkthrough with the Care Operations Director, the threshold was temporarily lowered by Care Analytics to address a backlog following a system outage. The system does not require an approved change ticket before configuration changes are applied. |
| **Risk / Impact** | Unapproved changes to automated approval logic increase the risk of credits being issued without appropriate review. Management's monitoring controls did not detect the change; it was identified through audit testing. |
| **Mitigating factors** | The change was temporary (August 20 to September 17) and the $50 auto-approval cap limited the exposure: the 193 credits average $25.35. The threshold was restored to 0.80 on September 18. These factors limit the amount but do not reduce the rating, because the change was not detected by any control. |
| **Recommendation** | Management should (1) enforce change management requirements for all model configuration changes, including documented approval prior to implementation; (2) implement automated alerts for threshold changes; and (3) review the 193 credits approved during the affected period to determine whether any should be recovered. |
| **Management Action Plan** | To be provided by process owner (status in G-1). |
| **Action Owner / Target Date** | TBD / TBD |

## Observation 2 – Credits Approved Outside Established Approval Authority
**Rating:** High

| | |
|---|---|
| **RCM ref (A-4)** | R2 / C2 (supervisor approval above limit); R4 design gap (no system block on self-approval) |
| **Condition** | Audit testing identified 15 credits totaling **$7,554.81** that exceeded the issuing representative's approval limit without evidence of supervisor approval. In addition, 7 credits totaling **$6,346.19** were approved by the same individual who issued them. |
| **Criteria** | POL-CC-014, Sections 3.5–3.6, require that credits exceeding a representative's limit be approved by a separate L3/L4 approver, and that employees not approve credits they have issued. |
| **Cause** | Per walkthrough with the Team Supervisor, the billing system does not prevent self-approval. Per walkthrough with IT Access Management, approval limits are not subject to periodic review. |
| **Risk / Impact** | Credits totaling up to **$13,901.00** were issued without independent review, increasing the risk of unauthorized or erroneous credits going undetected. |
| **Mitigating factors** | None effective. The monthly Team Credits Report (C9) would show these credits, but management has no evidence that the review was performed (C-2, EA-07), and Finance's monthly review (C11) compares totals only. No reliance was placed on either control. |
| **Recommendation** | Management should (1) configure system controls to prevent self-approval and block posting of credits above the issuer's limit without secondary approval; and (2) implement a periodic (e.g., quarterly) review of user approval limits. |
| **Management Action Plan** | To be provided by process owner (status in G-1). |
| **Action Owner / Target Date** | TBD / TBD |

## Observation 3 – GOODWILL Credits Issued Without a Customer Ticket
**Rating:** Medium

| | |
|---|---|
| **RCM ref (A-4)** | R7 / C5 (ticket required for GOODWILL credits) |
| **Condition** | We noted that 116 GOODWILL credits totaling **$19,867.63** were issued without an associated customer ticket. |
| **Criteria** | POL-CC-014, Section 3.2, requires that GOODWILL credits be supported by a customer ticket. |
| **Cause** | Per walkthrough with the Team Supervisor, tickets were not consistently created during high-volume periods, and the billing system does not require a ticket number before a GOODWILL credit can be posted. |
| **Risk / Impact** | Without supporting documentation, management cannot validate that these credits were appropriate, increasing the risk of revenue leakage. |
| **Mitigating factors** | 103 of the 116 credits have a free-text justification, and 109 are within the issuing representative's approval limit. A justification is not a substitute for a ticket, because it cannot be verified against the customer contact. Rating unchanged. |
| **Recommendation** | Management should (1) configure the billing system to require a ticket number before a GOODWILL credit can be posted; and (2) implement a monthly supervisory review of a sample of GOODWILL credits. |
| **Management Action Plan** | To be provided by process owner (status in G-1). |
| **Action Owner / Target Date** | TBD / TBD |

## Observation 4 – Recurring Billing-Error Credits Not Analysed by Root Cause
**Rating:** Medium (process effectiveness)

| | |
|---|---|
| **RCM ref (A-4)** | R14 / C9 (monthly supervisor monitoring; no root-cause analysis); efficiency analytics D-4 |
| **Condition** | BILLING_ERROR credits totaled **$56,765.99 (24.7% of credit dollars)** in Q3 2026. **267 accounts** received two or more billing-error credits in the quarter, totaling **$27,987.07**. GOODWILL, a discretionary category, was the largest driver at $73,300.56 (31.9%). Management does not analyse credits by reason code or root cause. |
| **Criteria** | Credits for billing errors should lead to correction of the underlying billing defect so the same customers are not repeatedly affected; credit spend should be monitored by driver, not only in total (good practice for operational effectiveness). |
| **Cause** | Per walkthrough, monitoring focuses on compliance and totals: supervisors review mainly large credits, and Finance compares total credits with budget. No process links billing-error credits to defect correction. |
| **Risk / Impact** | Recurring billing defects generate avoidable credits, repeat customer contacts and handling cost, and the cost is not visible to management. |
| **Mitigating factors** | Credits are processed promptly (median 2 days from ticket to credit, D-4 E3), so affected customers are made whole quickly. This limits customer impact but not the cost of recurring defects. |
| **Recommendation** | Management should (1) produce a monthly credit report by reason code and repeat account; (2) route repeat billing-error accounts to Billing Operations for defect correction; and (3) set targets for GOODWILL spend with monthly review. |
| **Management Action Plan** | To be provided by process owner (status in G-1, ISS-04). |
| **Action Owner / Target Date** | TBD / TBD |

## Observation 5 – Credits Not Recorded Completely and Accurately in the General Ledger
**Rating:** High

| | |
|---|---|
| **RCM ref (A-4)** | R15, R16, R19 / FC1, FC2, FC4, FC5 (interface, reconciliation, period lock, accrual reversal) |
| **Condition** | Full reconciliation of the billing subledger to the general ledger (GL) for Q3 2026 identified four recording errors in account 4910 Customer Credits & Adjustments: (1) the interface batch for July 22 was never posted (**$3,348.49**); (2) the batch for August 14 was posted twice (**$2,861.32**); (3) the batches for September 29–30 were posted to October (**$5,434.77**); and (4) a July accrual of **$3,200.00** was never reversed, so the same credits were recorded twice. Finance's monthly reconciliations for July and August showed no differences. |
| **Criteria** | POL-FIN-007, Sections 3.2, 3.3 and 3.7, require that credits be recorded in the period issued, that interface postings be reconciled to the billing subledger monthly with differences over $1,000 corrected before close, and that accruals auto-reverse. |
| **Cause** | Per walkthrough with the Accounting Manager (B-11), the interface has no check for missing or duplicate batches, and the monthly reconciliation uses a billing report built from the batches sent, so it agrees with the GL even when a batch is missing or duplicated. Month-end batches posted on October 1 took the October period. The accrual reversal flag is set manually and account 2150 is not reconciled. |
| **Risk / Impact** | Net effect on Q3: credits understated by **$2,721.94** (net revenue and operating income overstated by the same amount) and Accounts Receivable overstated by **$5,921.94**. More importantly, the reconciliation control cannot detect interface errors of any size, so future errors would also go undetected. |
| **Mitigating factors** | Customer bills were credited correctly in the billing system; the errors are in the general ledger only. Several items partly offset (net credits understated by $2,721.94), and all items are identified and can be corrected before the Q4 close and year-end reporting. These factors do not reduce the rating, because the reconciliation control cannot detect interface errors of any size. |
| **Recommendation** | Management should (1) reconcile the GL to the billing credit table by day, not to the interface report; (2) configure the interface to reject a batch date that has already posted and to alert on a missing batch; (3) assign periods by credit date; (4) make auto-reversal the default for accruals and reconcile 2150 monthly; and (5) post the corrections identified in D-5 before the Q4 close. |
| **Management Action Plan** | To be provided by process owner (status in G-1, ISS-09). |
| **Action Owner / Target Date** | TBD / TBD |

## Observation 6 – Manual Journal Entries Bypassed Approval, Period-Close and Classification Requirements
**Rating:** High

| | |
|---|---|
| **RCM ref (A-4)** | R17, R18 / FC3, FC4, FC6 (manual JE approval, period lock, review of manual entries) |
| **Condition** | Testing of all 7 manual journal entries to the credit accounts identified three exceptions. (1) **JE-00110**, a **$15,000.00** "Q3 credit true-up" that reduced credits, was prepared and approved by the Controller, had no supporting documentation, and was posted on Saturday, October 10, to the September period after it closed on October 6, without a reopen approval. (2) **JE-00101** reclassified **$27,786.15** of promotional bill credits from contra-revenue (4910) to marketing expense (6250), supported only by an email. (3) **JE-00064**, a **$12,400.00** accrual, was approved by a Senior Accountant who has no approval authority. |
| **Criteria** | POL-FIN-007, Sections 3.1 and 3.4–3.6, require that credits to customer bills (including promotional adjustments) be recorded as a reduction of revenue (ASC 606-10-32-25), that every manual entry be approved by an authorized person other than the preparer (entries by the Controller are approved by the CFO), that every entry have support, and that no entry be posted to a closed period without a formal reopen. |
| **Cause** | Per walkthrough (B-11), the ERP does not enforce approval limits or block self-approval, the Controller role can post to a closed period, the Senior Accountant role has approver access, and the monthly review of manual entries is run on close day, so later entries are never reviewed. |
| **Risk / Impact** | Q3 net revenue is overstated by **$42,786.15** from these entries, and operating income by **$15,000.00**. JE-00110 shows every indicator of management override of controls. The control environment over manual entries cannot be relied upon. |
| **Mitigating factors** | JE-00064 was supported and reversed, so it caused no misstatement. JE-00101 was approved by the Controller and its description states its purpose, so it was not concealed. **No mitigating factor exists for JE-00110**: there is no support, no independent approval and no review after close. Rating unchanged. |
| **Recommendation** | Management should (1) configure the ERP to enforce approval limits, block self-approval and lock closed periods for all roles; (2) remove approver access from the Senior Accountant role; (3) require CFO approval of all Controller entries; (4) run the manual entry review after the last posting for the period; and (5) reverse JE-00110 unless support is provided and reverse JE-00101. |
| **Escalation** | JE-00110 was escalated to the Chief Audit Executive on 2026-12-12, before discussion with the Controller. The CAE will decide on reporting to the Audit Committee and on sharing it with the external auditor. No conclusion on intent has been drawn. |
| **Management Action Plan** | To be provided by the CFO (status in G-1, ISS-10). |
| **Action Owner / Target Date** | TBD / TBD |

---
*Note: A single credit may be reported under more than one exception; therefore, dollar amounts across Observations 1–4 are not additive. Observations 5–6 are measured on the general ledger and are additive with each other: together they explain the full $45,508.09 difference in D-5. Observation ratings and management action plans will be finalized with the engagement lead and process owners.*

**Preparer:** Keerthana Veeramreddy  **Reviewer:** Engagement lead (simulated), see A-5
