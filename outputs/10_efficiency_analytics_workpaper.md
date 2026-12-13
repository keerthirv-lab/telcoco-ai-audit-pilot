# D-4 Operational Efficiency and Effectiveness Analytics

| | |
|---|---|
| **Workpaper ref** | D-4 |
| **Engagement** | TelcoCo Billing Credits & Adjustments Audit, Q3 2026 (IA-2026-CC-01) |
| **Objective** | Assess whether the credit process is efficient and effective, beyond control compliance: what drives credits, whether causes recur, how fast credits are processed, and how well automation is used |
| **Population** | 5,074 credits, $229,608.28 (C-1); tickets file for cycle time |
| **Procedure** | Analytics E1–E5, run with [`analysis/efficiency_analytics.py`](../analysis/efficiency_analytics.py) on 2026-12-10; output in `outputs/efficiency/` |
| **Prepared by / date** | Keerthana Veeramreddy, 2026-12-10 |
| **Reviewed by / date** | Engagement lead (simulated), 2026-12-13; review notes in A-5 |

*Fictional data, created for an audit training project.*

## 1. Results
### E1 – What drives credit spend (by reason code)
| Reason code | Credits | Jul | Aug | Sep | Total | % of $ |
|---|---|---|---|---|---|---|
| GOODWILL | 1,327 | $25,400 | $27,816 | $20,085 | $73,300.56 | 31.9% |
| BILLING_ERROR | 1,275 | $20,424 | $19,269 | $17,073 | $56,765.99 | 24.7% |
| OUTAGE | 1,207 | $18,007 | $12,480 | $15,300 | $45,786.53 | 19.9% |
| PROMO_ADJ | 619 | $9,102 | $9,408 | $9,276 | $27,786.15 | 12.1% |
| DEVICE_RETURN | 626 | $9,652 | $7,368 | $8,308 | $25,327.52 | 11.0% |
| (blank) | 20 | $174 | $71 | $397 | $641.53 | 0.3% |

**Observation:** GOODWILL is the largest category and is discretionary. It rose in August (the outage backlog month) while 116 GOODWILL credits had no ticket (D-2, T07). BILLING_ERROR credits ($56.8K) are a cost of upstream billing defects, not customer service.

### E2 – Do the causes recur?
| Measure | Result |
|---|---|
| Accounts with 2 or more BILLING_ERROR credits in the quarter | **267 accounts, $27,987.07** |
| Accounts with 3 or more credits of any kind | 926 of 1,876 credited accounts (49%), $165,041.01 (72% of credit $) |

**Observation:** Billing errors recur on the same accounts. Credits fix the bill but not the cause. Per the walkthrough (B-3), supervisors review mainly large credits and Finance reviews totals only, so no one analyses credits by root cause.

### E3 – Processing time (ticket opened to credit issued)
| Credits with a matching ticket | Median | 90th percentile | Maximum |
|---|---|---|---|
| 4,889 | 2 days | 3 days | 8 days |

**Observation:** Processing is timely. No efficiency issue noted.

### E4 – Approval workload and automation
| Approval path | Credits | Amount |
|---|---|---|
| Manual, within rep limit (no second review) | 3,934 | $196,089 |
| Auto-approved by model | 1,123 | $27,428 |
| Manual, supervisor approved | 11 | $6,991 |

Of 3,701 credits of $50 or less (eligible for auto-approval), **1,119 (30.2%)** were auto-approved; the rest were processed manually.

**Observation:** 85% of credit dollars post on the rep's own authority with no second review, so detective monitoring (C9) carries most of the risk, and C9 has no evidence of review (B-4). The low auto-approval rate may reflect conservative model scoring or underuse of automation; the model owner should confirm, as part of the model monitoring gap (R13).

### E5 – Outage credits by region
Outage credits are spread evenly across regions and months (detail in `E5_outage_by_region_month.csv`). **Limitation:** no network incident data was provided, so outage credits could not be matched to confirmed outages.

## 2. Data limitations
The data has no handling time, staffing or cost-per-credit fields, so labour efficiency could not be measured. In a live audit, this would come from the contact-center workforce system.

## 3. Conclusion
The process is **timely** (E3) but **not fully effective**: credits are managed for compliance, not for cause. Recurring billing-error credits (E2) and discretionary GOODWILL spend (E1) are not analysed by management. Reported as **Observation 4** in F-2. The automation and approval findings (E4) support Observations 1 and 2.

**Preparer:** Keerthana Veeramreddy  **Reviewer:** Engagement lead (simulated), see A-5
