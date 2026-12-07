# Qlik Cloud Dashboard – Specification

**Data files** (`outputs/qlik/`):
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
