# D-1 Test Scripts – Key Analytic Tests

| | |
|---|---|
| **Workpaper ref** | D-1 |
| **Engagement** | TelcoCo Billing Credits & Adjustments Audit, Q3 2026 (IA-2026-CC-01) |
| **Purpose** | Document the design of six key full-population tests (four on credits, two on the general ledger): risk, criteria, procedure, exception definition and judgments applied |
| **Population** | All 5,074 credits, 2026-07-01 to 2026-09-30 (data validated in C-1); general ledger extract, 110 entries (validated in C-3) |
| **Queries** | `sql/` folder; results in D-2 (credits) and D-5 (general ledger) |
| **Prepared by / date** | Keerthana Veeramreddy, 2026-12-07; F01 and F04 added 2026-12-12 (queries drafted with AI assistance; logic reviewed and validated by the auditor) |
| **Reviewed by / date** | Engagement lead (simulated), 2026-12-13; review notes in A-5 |

---

## T01 – Over-limit credits with no supervisor approval
| | |
|---|---|
| **Risk / control** | R2 / C2 (A-4) |
| **Criteria** | POL-CC-014 §3.5–3.6: a credit above the employee's limit needs approval by a different L3/L4 employee |
| **Procedure** | 1. Join each credit to the issuing rep's `approval_limit`. 2. Keep manual credits only (auto-approved credits are tested in T12). 3. Keep credits where `amount > approval_limit`. 4. Keep credits where `approver_id` is blank. |
| **Exception** | Manual credit above the rep's limit with no approver recorded |
| **Result** | **15 credits, $7,554.81** |
| **Validation** | The first version returned 17 rows. Review showed 2 were auto-approved, so they were moved to T12 and the filter was refined. Item C004820 reperformed in D-3. |

## T02 – Split credits (avoiding the approval limit)
| | |
|---|---|
| **Risk / control** | R3 / no control identified (design gap) |
| **Criteria** | POL-CC-014 §3.7: credits must not be split to stay within an approval limit |
| **Procedure** | 1. Keep credits each **at or under** the rep's limit (over-limit credits are covered by T01). 2. Group by **same rep + same account + same day**. 3. Keep groups with **2 or more credits** whose **combined total exceeds the rep's limit**. |
| **Exception** | Group of credits meeting all conditions above |
| **Result** | **7 groups, 20 credits, $2,651.36** |
| **Validation** | Group R058 ($67.71 + $79.12 against a $100 limit) was suspected to be a false positive. Reperformance (D-3) confirmed it as a real exception: no ticket, "supervisor said ok" with no approver recorded, and the account phone number matches the rep's. |

## T09 – Credits issued by a terminated rep (ITGC: access removal)
| | |
|---|---|
| **Risk / control** | R9 / C7 (A-4) |
| **Criteria** | Billing access must be removed when a rep leaves (POL-CC-014 §4, IT Access Management) |
| **Procedure** | 1. Join each credit to the rep's `termination_date`. 2. Keep reps with a termination date. 3. Keep credits dated **after** the termination date and calculate days after termination. |
| **Exception** | Credit issued after the rep's termination date |
| **Judgment applied** | Credits **on** the termination date are excluded because the rep may have worked that day. "On or after" would return 13 rows instead of 9. |
| **Result** | **9 credits, $399.64**, up to 47 days after termination |
| **Validation** | Item C005032 reperformed in D-3 |

## T12 – Auto-approval model used outside policy
| | |
|---|---|
| **Risk / control** | R11, R12 / C9a, C10 (A-4) |
| **Criteria** | POL-CC-014 §3.8: auto-approval only when amount ≤ $50 **and** model score ≥ the approved threshold; threshold changes need an approved change ticket |
| **Procedure** | 1. Build a **timeline of thresholds** from the model configuration change log (which threshold was in effect, from when to when). 2. Match each auto-approved credit to the threshold **in effect on its date**. 3. Flag credits where amount > $50 **or** score < the threshold in effect. |
| **Exception** | Auto-approved credit outside the cap or below the threshold in effect |
| **Judgment applied** | The threshold changed during the period. Change MC002 (0.80 → 0.70) had no ticket and no approver, so testing against one fixed threshold would give wrong results. |
| **Result** | **8 credits, $585.80** outside policy. Follow-up T12b: **193 credits, $4,891.75** approved only because of the unapproved change. |
| **Validation** | Item C000780 reperformed in D-3 |

## F01 – Daily reconciliation of billing credits to the general ledger
| | |
|---|---|
| **Risk / control** | R15 / FC1, FC2 (A-4) |
| **Criteria** | POL-FIN-007 §3.3: every daily billing batch posts to the GL once, for the subledger total; differences over $1,000 are corrected before close |
| **Procedure** | 1. Total the credits in the billing credit table by credit date (the subledger). 2. Total the interface postings to account 4910 by batch date, and count the entries per batch. 3. Join the two by date (full outer join, so a date missing on either side still shows). 4. Flag dates where the amounts differ, no batch posted, or more than one batch posted. |
| **Exception** | A credit date with no GL batch, more than one batch, or a different amount |
| **Judgment applied** | Finance reconciles to a billing report built from the batches that were sent, so a missing or duplicate batch is on both sides and the reconciliation still agrees. Reconciling to the credit table itself, by day, is independent of the interface and finds these errors. |
| **Result** | **2 exceptions:** batch 2026-07-22 never posted (**$3,348.49**); batch 2026-08-14 posted twice (**$2,861.32**) |
| **Validation** | Both traced to source in D-5 section 2 |

## F04 – Journal entry risk analytics (management override)
| | |
|---|---|
| **Risk / control** | R17 / FC3, FC4, FC6 (A-4) |
| **Criteria** | POL-FIN-007 §3.4–3.6; fraud-risk indicators for journal entries commonly used in journal entry testing |
| **Procedure** | 1. Group manual GL lines into entries. 2. Give one point for each indicator: round amount (a multiple of $1,000), weekend posting, posted after the period closed, prepared by the Controller or CFO, vague description ("true-up", "adjust", "plug", "misc"), no support. 3. Select entries with 2 or more points for follow-up. |
| **Exception** | An entry with 2 or more indicators, confirmed by follow-up |
| **Judgment applied** | One indicator alone is common (accruals are often round), so the threshold is 2. Entries prepared by senior finance staff are escalated to the CAE, not to the preparer's own team. |
| **Result** | **1 entry: JE-00110, $15,000.00, 6 of 6 indicators** (self-approved by the Controller, no support, posted on a Saturday after close) |
| **Validation** | Traced to source in D-5 section 2; escalated per D-5 section 5 |

---

## Conclusion
The six tests are designed to address the related risks and policy criteria, run on the full population, and were validated by reviewing query logic, reconciling results to expectations and reperforming exceptions against source data (D-3). Results for all tests are summarized in D-2 (credits) and D-5 (general ledger).

**Preparer:** Keerthana Veeramreddy  **Reviewer:** Engagement lead (simulated), see A-5

---

## Appendix – SQL terms for non-technical reviewers
- `JOIN` works like XLOOKUP: it pulls matching rows from another table, such as the rep's limit for each credit.
- `WHERE` works like an Excel filter: it keeps only rows that meet the condition.
- `GROUP BY` works like a pivot table: it totals rows that share the same values.
- `FULL OUTER JOIN` keeps rows from both tables even when there is no match, like doing XLOOKUP both ways. F01 uses it so a day missing from the GL still shows up.

Automated testing works the same way whether a bot runs the queries or a notebook does: it pulls the full population, compares it with reference data and flags exceptions. The auditor validates the logic and confirms exceptions before any finding is raised.
