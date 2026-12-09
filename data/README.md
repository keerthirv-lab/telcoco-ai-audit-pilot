# Data dictionary

All data is fictional. Audit period: **Q3 2026 (2026-07-01 to 2026-09-30)**. Exceptions were planted on purpose so test results could be checked against an answer key (kept out of this repository).

| File | Rows | What it is |
|---|---|---|
| `credits.csv` | 5,074 | Every billing credit and reversal posted in the quarter (the audit population) |
| `reps.csv` | 60 | Customer care reps who issue credits (HR and system-access view) |
| `accounts.csv` | 2,200 | Customer accounts that received credits |
| `tickets.csv` | 4,886 | Customer service tickets that support credits |
| `level_limits.csv` | 4 | Policy: highest approval limit allowed for each job level |
| `model_config_changes.csv` | 3 | Change log for the auto-approval model's score threshold |

## credits.csv
| Column | Meaning |
|---|---|
| `credit_id` | Unique credit ID (C000001…) |
| `account_id` | Customer account credited → `accounts.csv` |
| `rep_id` | Rep who issued the credit → `reps.csv` |
| `credit_date` | Posting date |
| `amount` | Credit amount in USD |
| `reason_code` | `BILLING_ERROR`, `DEVICE_RETURN`, `GOODWILL`, `OUTAGE`, `PROMO_ADJ` (blank on some planted exceptions) |
| `ticket_id` | Supporting ticket → `tickets.csv` (blank on 160 credits) |
| `justification_text` | Free text the rep typed to justify the credit |
| `approval_type` | `auto` = approved by the model; `manual` = approved by the rep within their limit, or by a supervisor |
| `model_score` | Auto-approval model score (0–1). Auto-approval is allowed only if amount ≤ $50 **and** score ≥ the threshold in effect |
| `approver_id` | Supervisor who approved the credit. Required only when the amount is over the rep's approval limit, so it is usually blank |
| `transaction_type` | `CREDIT` or `REVERSAL` (correction of a wrong credit) |
| `original_credit_id` | For reversals and re-issues: the credit being corrected |

## reps.csv
| Column | Meaning |
|---|---|
| `rep_id`, `rep_name` | Rep ID and (fictional) name |
| `region` | Central, East, South, West |
| `job_level` | L1–L4 |
| `approval_limit` | Approval limit set in the billing system. Should not exceed the policy limit for the job level in `level_limits.csv` |
| `status` | `Active` or `Terminated` |
| `hire_date`, `termination_date` | Employment dates (used to find credits issued after termination) |
| `address`, `phone` | Rep's home contact details (used to find credits to the rep's own or related accounts) |

## accounts.csv
| Column | Meaning |
|---|---|
| `account_id` | Unique account ID |
| `region` | Central, East, South, West |
| `status`, `closed_date` | `Active` or `Closed`, and when it closed |
| `address`, `phone` | Customer contact details (matched against reps' details) |

## tickets.csv
| Column | Meaning |
|---|---|
| `ticket_id` | Ticket ID (TCK-…) |
| `account_id` | Account the ticket was opened for |
| `opened_date` | Date opened |
| `category` | Billing, Billing inquiry, Device, Final bill, Network, Promotion, Service issue |
| `summary` | Agent's resolution note |
| `amount_approved` | Credit amount the ticket supports |
| `status` | `Resolved` or `Closed - no credit due` |

## level_limits.csv
| Column | Meaning |
|---|---|
| `job_level` | L1–L4 |
| `max_allowed_approval_limit` | Policy limit: L1 $100, L2 $250, L3 $500, L4 $1,000 |

## model_config_changes.csv
| Column | Meaning |
|---|---|
| `change_id`, `change_date` | Change ID and the date it took effect |
| `old_threshold`, `new_threshold` | Model score threshold before and after the change |
| `auto_amount_cap` | Highest amount the model may auto-approve ($50) |
| `ticket_id`, `approver_id` | Change ticket and approver. Both are required by policy; blank means the change was not approved |
