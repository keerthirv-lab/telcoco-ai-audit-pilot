# D-1 Test Scripts – Key Analytic Tests

| | |
|---|---|
| **Workpaper ref** | D-1 |
| **Engagement** | TelcoCo Billing Credits & Adjustments Audit, Q3 2026 (IA-2026-CC-01) |
| **Purpose** | Document the design of four key full-population tests: risk, criteria, procedure, exception definition and judgments applied |
| **Population** | All 5,074 credits, 2026-07-01 to 2026-09-30 (data validated in C-1) |
| **Queries** | `sql/` folder; results in D-2 |
| **Prepared by / date** | Keerthana Veeramreddy, 2026-12-07 (queries drafted with AI assistance; logic reviewed and validated by the auditor) |
| **Reviewed by / date** | ______ |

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

---

## Conclusion
The four tests are designed to address the related risks and policy criteria, run on the full population, and were validated by reviewing query logic, reconciling results to expectations and reperforming exceptions against source data (D-3). Results for all tests are summarized in D-2.

**Preparer:** ______  **Reviewer:** ______

---

## Appendix – SQL terms for non-technical reviewers
- `JOIN` works like XLOOKUP: it pulls matching rows from another table, such as the rep's limit for each credit.
- `WHERE` works like an Excel filter: it keeps only rows that meet the condition.
- `GROUP BY` works like a pivot table: it totals rows that share the same values.

Automated testing works the same way whether a bot runs the queries or a notebook does: it pulls the full population, compares it with reference data and flags exceptions. The auditor validates the logic and confirms exceptions before any finding is raised.
