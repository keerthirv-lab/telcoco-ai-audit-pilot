# Verify AI Output – Auditor Checklist

Use this checklist on every AI draft (narrative, RCM, audit program, findings) **before** relying on it.

## Before reading the AI output
- [ ] **1. List the facts in the source.** From the source document(s), list every number, role/level, system, and "must / requires / prohibits" statement.

## While reviewing
- [ ] **2. Tick off each fact.** Every fact from step 1 appears in the AI output, unchanged. Anything unticked was **dropped**.
- [ ] **3. Look for warning words:**
  - *Blurred:* "certain", "appropriate level", "configured", "where applicable", "as needed"
  - *Strengthened or invented:* "ensures", "validates", "system requires", "reviews for unusual trends"
  - *Overconfident:* "no assumptions were made", ratings or conclusions before testing
- [ ] **4. Demand sources.** Every statement quotes the source sentence it came from; anything without one is marked **UNSUPPORTED**.
- [ ] **5. Check conflicts.** Where sources disagree (policy vs. SOP vs. walkthrough), the AI flags the conflict instead of picking one.
- [ ] **6. Compare to a standard risk list:** who can do it, who approves it, who can change the system, who leaves, who monitors it? (approval, SoD, change management, access, monitoring)

## After reviewing
- [ ] **7. Ask the AI to self-check:** *"List every fact you dropped and every statement not in the source."* Then verify its answer too.
- [ ] **8. Confirm with data and people.** Test the population with SQL; confirm the narrative with the process owner.
- [ ] **9. Log it.** Save the prompt, the raw output and every change you made, with the reason.

> AI drafts; the auditor verifies. Nothing goes into a workpaper until it has passed this checklist.
