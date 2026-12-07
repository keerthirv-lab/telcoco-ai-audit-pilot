# Audit Test Results – Summary

Run date: 2026-12-07  |  Project: BigQuery `telcoco_audit`  |  Population: all credits (no sampling)

> Automated run. Results are **not findings** until reviewed by the auditor (5 exceptions re-performed per test).

| Test | Description | Rows | $ amount | Status |
|---|---|---|---|---|
| V1 | Record counts per table (compare to source file row counts) | 5 |  | ran |
| V2 | Control totals for credits (compare to source file totals) | 1 |  | ran |
| V3 | Duplicate credit IDs (expect 0) | 0 |  | ran |
| V4 | Referential integrity: credits pointing to unknown accounts or reps (expect 0) | 2 |  | ran |
| V5 | Credits outside the audit period (expect 0) | 1 |  | ran |
| T01 | Over-limit credits with no supervisor approval | 15 | $7,554.81 | ran |
| T02 | Split credits: same rep + same account + same day, 2 or more credits, | 7 | $2,651.36 | ran |
| T03 | Related-party credits: account address or phone matches the issuing rep | 12 | $2,394.19 | ran |
| T04 | Credits issued on or after the account's closed date | 10 | $444.03 | ran |
| T05 | Credits with no reason code (policy POL 3.1) | 20 | $641.53 | ran |
| T06 | Reversed and re-issued at a HIGHER amount than the original (POL 3.9) | 6 | $2,030.86 | ran |
| T07 | GOODWILL credits with no customer ticket (POL 3.2) | 116 | $19,867.63 | ran |
| T08a | Rep outliers: total credits vs. median of all reps (flag > 3x median) | 1 |  | ran |
| T08b | Benford's Law: first-digit distribution of credit amounts vs. expected | 9 |  | ran |
| T09 | Credits issued AFTER the rep's termination date (access not removed timely) | 9 | $399.64 | ran |
| T10 | Self-approval: rep approved their own credit (SoD, POL 3.6) | 7 | $6,346.19 | ran |
| T11 | Excessive access (UAR): system approval limit above policy max for job level (POL 3.5) | 3 |  | ran |
| T12 | Auto-approved credits outside policy: above $50 cap, or score below the | 8 | $585.80 | ran |
| T12b | Impact of the UNAPPROVED threshold change: credits auto-approved with a score | 1 | $4,891.75 | ran |
| T12c | Auto-approval rate by region (outcome monitoring / possible bias) | 4 |  | ran |
| T13 | Threshold changes without a change ticket or approver (change management) | 1 |  | ran |