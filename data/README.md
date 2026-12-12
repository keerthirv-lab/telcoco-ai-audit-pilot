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
| `gl_journal_entries.csv` | 220 lines (110 entries) | General ledger (GL) lines for accounts 1200, 2150, 4910 and 6250, posted 2026-07-01 to 2026-10-10 in any period |
| `gl_trial_balance.csv` | 12 | Trial balance for the 4 accounts, July to September 2026 |
| `gl_users.csv` | 6 | Finance staff who prepare and approve journal entries, with approval limits |
| `gl_period_close.csv` | 3 | Close date for each Q3 month and whether it was reopened |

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

## gl_journal_entries.csv
| Column | Meaning |
|---|---|
| `je_id`, `line_no` | Journal entry number (JE-00001…) and line within the entry |
| `posting_date` | Date the entry was posted in the ERP |
| `period` | Accounting period the entry was posted to (YYYY-MM) |
| `source` | `BILLING_INTERFACE` (daily credit batch from billing), `MANUAL` (keyed by Finance), `SYSTEM_REVERSAL` (automatic reversal of an accrual) |
| `batch_date` | For interface entries: the credit date the batch covers. Blank for other entries |
| `entry_type` | `STANDARD`, `ACCRUAL`, `REVERSAL`, `RECLASS`, `ADJUSTMENT` |
| `account` | 1200 Accounts Receivable – Customers; 2150 Accrued Customer Credits; 4910 Customer Credits & Adjustments (contra-revenue); 6250 Marketing & Promotions Expense |
| `debit`, `credit` | Line amounts in USD |
| `description` | Entry description |
| `preparer_id`, `approver_id` | Finance user who prepared and approved the entry → `gl_users.csv` (`SYSTEM` for automated entries) |
| `support_ref` | Supporting document reference. Blank = no support attached |
| `auto_reverse` | `Y` if the entry is set to reverse automatically on day 1 of the next period |
| `reversal_of` | For reversals: the entry being reversed |

## gl_trial_balance.csv
| Column | Meaning |
|---|---|
| `period`, `account`, `account_name` | Month and GL account |
| `opening_balance`, `period_activity`, `ending_balance` | Balances in USD, debit positive. 4910 and 6250 show Q3 activity only |

## gl_users.csv
| Column | Meaning |
|---|---|
| `user_id`, `name`, `title` | Finance user (fictional) |
| `je_approval_limit` | Highest manual entry the user may approve under POL-FIN-007 (0 = may not approve) |

## gl_period_close.csv
| Column | Meaning |
|---|---|
| `period`, `close_date` | Month and the date it was closed |
| `reopened`, `reopen_approved_by`, `reopen_ticket` | Whether the period was formally reopened after close, and the approval |
