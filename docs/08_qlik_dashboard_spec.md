# Qlik Cloud Dashboard – Specification

## Fast build (about 30–40 minutes, one sheet)
**Use these two files** (`outputs/qlik/`). They share only `credit_id`, so Qlik links them correctly (no synthetic keys):
- `qlik_credits.csv`: all 5,074 credits, one row each, with `amount`, `rep_name`, `rep_region`, `month`, `flagged` (Yes/No)
- `qlik_tests.csv`: one row per credit per failed test (`test_id`, `test_name`, `category`), 223 rows

Reconciled totals: 5,074 credits, $229,608.28; flagged 174 credits, $31,111.65 (13.5%).

| # | Object | Chart | Dimension | Measure |
|---|---|---|---|---|
| 1 | Credits tested | KPI | – | `Count(DISTINCT credit_id)` |
| 2 | Flagged credits | KPI | – | `Count({<flagged={'Yes'}>} DISTINCT credit_id)` |
| 3 | Flagged $ | KPI | – | `Sum({<flagged={'Yes'}>} amount)` |
| 4 | % of credit $ flagged | KPI | – | `Sum({<flagged={'Yes'}>} amount) / Sum(amount)` (number format: %) |
| 5 | Flagged $ by test | Bar, horizontal, sort by measure | `test_name` | `Sum(amount)` |
| 6 | Flagged $ by region | Bar | `rep_region` | `Sum({<flagged={'Yes'}>} amount)` |
| 7 | Filters | Filter pane | `category`, `test_name`, `rep_region`, `month` | – |

Screenshot: `screenshots/qlik_overview.png`. The fuller two-sheet design below is optional.

---

## Full design (optional)

**Original data files** (`outputs/qlik/`; for Qlik use the two files in Fast build above, because these two share several column names):
- `exceptions.csv`: one row per credit per failed test. There are 223 rows covering 174 unique credits, because one credit can fail several tests.
- `all_credits.csv`: all 5,074 credits, with `flagged` = Yes/No (the population view).

The two files link automatically on `credit_id`.

## Headline numbers (Q3 2026, fictional)
| KPI | Value |
|---|---|
| Credits tested (full population) | 5,074 credits, $229,608.28 |
| Unique credits flagged | 174 credits, **$31,111.65 (13.5% of credit dollars)** |
| Annualized flagged credits (× 4 quarters) | ≈ **$124K a year** |
| Credits approved only because of the unapproved model threshold change (T12b) | 193 credits, $4,891.75 |

*Flagged does not mean lost. Flagged dollars are credits that failed a control and need follow-up. Annualizing assumes the same rate continues.*

## Sheet 1 – Overview
| Object | Chart type | Dimension | Measure |
|---|---|---|---|
| Credits tested | KPI | – | `Count(DISTINCT credit_id)` from all_credits |
| Flagged credits | KPI | – | `Count({<flagged={'Yes'}>} DISTINCT credit_id)` |
| Flagged $ | KPI | – | `Sum({<flagged={'Yes'}>} amount)` |
| % of credit $ flagged | KPI | – | `Sum({<flagged={'Yes'}>} amount) / Sum(amount)` |
| Exceptions by test | Bar (horizontal, sorted by $) | test_name | `Sum(amount)` |
| Exceptions by category | Donut | category (Business / ITGC / AI model) | `Count(credit_id)` |
| Filters | Filter pane | category, test_name, rep_region, month | – |

## Sheet 2 – Who and where
| Object | Chart type | Dimension | Measure |
|---|---|---|---|
| Top 10 reps by flagged $ | Bar, limited to top 10 | rep_name | `Sum(amount)` |
| Flagged $ by region | Bar | rep_region | `Sum(amount)` |
| Trend by month | Line | month | `Sum(amount)`, `Count(DISTINCT credit_id)` |
| Detail | Table | credit_id, test_name, rep_name, credit_date, reason_code | amount |

## Screenshots for the repo
Save these to `screenshots/`: `qlik_overview.png` and `qlik_who_where.png`.
