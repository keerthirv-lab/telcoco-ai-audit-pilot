# Key Audit Tests in Plain English

How four of the SQL tests work, written for auditors. Each one runs on the full population (all 5,074 credits). Full queries: `sql/`.

**SQL words used below:**
- `JOIN` works like XLOOKUP. It pulls matching rows from another table, e.g. the rep's limit for each credit.
- `WHERE` works like an Excel filter. It keeps only the rows that meet the condition.
- `GROUP BY` works like a pivot table. It adds up rows that share the same values.

---

## T01 – Over-limit credits with no supervisor approval
**Risk:** A rep issues a large credit without the approval the policy requires.
**Control:** A manual credit above the rep's approval limit needs a supervisor's approval.

**What the query does:**
1. Look up each credit's rep in the reps table and pull their `approval_limit` (JOIN).
2. Keep only manual credits (auto-approved credits are tested by the model control in T12).
3. Keep credits where `amount > approval_limit`.
4. Keep credits where `approver_id` is blank.

**Result:** 15 credits, $7,554.81.
**Review note:** The first version (v1) returned 17 rows. Reviewing them showed 2 were auto-approved, so they were moved to T12. The filter was refined after reviewing the results.

---

## T02 – Split credits (avoiding the approval limit)
**Risk:** A rep breaks one large credit into smaller ones, each under their limit, to avoid needing approval.

**What the query does:**
1. Keep credits that are each **at or under** the rep's limit. Credits over the limit are already covered by T01.
2. Group by **same rep + same account + same day**, like a pivot table.
3. Keep groups with **2 or more credits** whose **combined total is over the rep's limit**.

**Result:** 7 groups, 20 credits.
**Review note:** One group, R058 ($67.71 + $79.12 against a $100 limit), was expected to be a false positive. Checking the source data confirmed it as a real exception: no ticket, "supervisor said ok" with no approver recorded, and the account's phone number matches the rep's.

---

## T09 – Credits issued by a terminated rep (ITGC: access removal)
**Risk:** A terminated employee's system access isn't removed and is still used.

**What the query does:**
1. Look up each credit's rep and their `termination_date` (JOIN).
2. Keep reps who have a termination date.
3. Keep credits dated **after** the termination date, and count how many days after.

**Judgment call:** Credits **on** the termination date are excluded, because the rep may have worked their last day. Using "on or after" would return 13 rows instead of 9.
**Result:** 9 credits, up to 47 days after termination.

---

## T12 – Auto-approval model used outside policy
**Risk:** The automated model approves credits it shouldn't, either because it is set up wrong or because someone changed its threshold without approval.
**Control:** Auto-approval is allowed only when amount ≤ $50 **and** model score ≥ the approved threshold.

**What the query does:**
1. Build a **timeline of thresholds** from the configuration change log: which threshold was in effect, and from when until when.
2. Match each auto-approved credit to the threshold **in effect on its date**, not today's threshold.
3. Flag credits where amount > $50 **or** score < the threshold in effect.

**Why the timeline matters:** The threshold changed during the audit period. One change (MC002, 0.80 → 0.70) had no ticket and no approver. Testing against a single fixed threshold would give wrong results.
**Result:** 8 credits outside policy. Follow-up test T12b: 193 credits ($4,891.75) were approved **only** because of the unapproved change.

---

## How this connects to existing practice
Automated testing works the same way whether a bot runs the queries at work or Colab runs them here: it pulls the full population, compares it against reference data, and flags exceptions. AI helped **draft** these queries. Every query was validated by reviewing its logic, reconciling results to expected exceptions, and reperforming 6 exceptions against source data.
