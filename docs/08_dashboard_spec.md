# Dashboard Specification (built in Looker Studio)

**Data files** (`outputs/dashboard/`):
- `credits_population.csv`: all 5,074 credits, one row each, with `amount`, `rep_name`, `rep_region`, `month` and `flagged` (Yes/No). This is the population view.
- `exceptions.csv`: one row per credit per failed test (`test_id`, `test_name`, `category`, `rep_region`, `amount`, …). It has 223 rows covering 174 unique credits, because one credit can fail several tests.

Each chart uses one file, so no blending is needed. Scorecards come from the population file, which counts each credit once. Bar charts come from the exceptions file, which shows each test a credit failed.

**Reconciled totals (Q3 2026, fictional):** 5,074 credits, $229,608.28. Flagged: 174 credits, $31,111.65 (13.5%), which is about $124K a year if the quarter is typical. *Flagged does not mean lost.*

| # | Object | Type | Data source | Setting |
|---|---|---|---|---|
| 1 | Credits tested | Scorecard | credits_population | `credit_id`, Count Distinct |
| 2 | Flagged credits | Scorecard | credits_population | `credit_id`, Count Distinct; filter `flagged` = Yes |
| 3 | Flagged $ | Scorecard | credits_population | `amount`, Sum; filter `flagged` = Yes |
| 4 | % of credit $ flagged | Scorecard | credits_population | Calculated field `SUM(CASE WHEN flagged = "Yes" THEN amount ELSE 0 END) / SUM(amount)`, Percent |
| 5 | Flagged $ by test | Bar (horizontal, sorted descending) | exceptions | Dimension `test_name`, metric `amount` (Sum) |
| 6 | Flagged $ by region | Bar | exceptions | Dimension `rep_region`, metric `amount` (Sum) |

The bars by test add up to about $40.9K, which is more than the $31.1K flagged total, because one credit can fail several tests. East has about twice the flagged dollars of any other region, so it is the next area to examine.

Screenshot: `screenshots/looker_studio_overview.png`.

*Why Looker Studio:* it is free with a Google account and the data was already on Google Cloud. Qlik's trial requires a business email. The same design (KPIs, breakdown by test and region, filters) carries over to Qlik, Power BI or Tableau.
