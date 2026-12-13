# C-3 General Ledger Data Completeness and Accuracy (IPE)

| | |
|---|---|
| **Workpaper ref** | C-3 |
| **Engagement** | TelcoCo Billing Credits & Adjustments Audit, Q3 2026 (IA-2026-CC-01) |
| **Objective** | Confirm that the general ledger (GL) extract is complete and accurate before it is relied on for the financial tests (D-5) |
| **Source** | ERP GL extract for accounts 1200, 2150, 4910 and 6250: all journal entry lines posted 2026-07-01 to 2026-10-10, in any period (so entries posted after quarter end are included for cut-off testing); Q3 trial balance; GL user listing; close calendar |
| **Procedure** | Check that every entry balances, that the trial balance agrees to the GL detail and rolls forward, and that journal entry numbers are continuous |
| **Queries** | V6–V8 in [sql/04_financial_tests.sql](../sql/04_financial_tests.sql); raw output in `outputs/financial/V6–V8.csv` |
| **Prepared by / date** | Keerthana Veeramreddy, 2026-12-12 |
| **Reviewed by / date** | Engagement lead (simulated), 2026-12-13; review notes in A-5 |

*Fictional data, created for an audit training project.*

## 1. Extract profile
| Item | Result |
|---|---|
| Journal entry lines / entries | 220 lines, 110 entries (JE-00001 to JE-00110) |
| Entries by source | Billing interface 101; manual 7; system auto-reversal 2 |
| Entries by period | 2026-07: 31; 2026-08: 34; 2026-09: 33; 2026-10: 12 (subsequent period, used for cut-off) |
| Posting dates | 2026-07-02 to 2026-10-10 |
| Total debits = total credits | $333,080.15 = $333,080.15 ✓ |

## 2. Results
| # | Check | Expected | Result | Status |
|---|---|---|---|---|
| V6 | Every journal entry balances (debits = credits) | 0 unbalanced entries | 0 | No exception ✓ |
| V7 | Trial balance activity agrees to GL detail, and opening + activity = ending, for each account and month | 0 differences | 0 (12 account-months checked) | Agreed ✓ |
| V8 | Journal entry numbers are continuous (no entries removed from the extract) | 0 missing numbers | JE-00001 to JE-00110, 110 entries, 0 missing | No exception ✓ |

**Tickmark:** ✓ = agreed without exception.

## 3. What this check does and does not cover
These checks show that the extract is a complete and accurate copy of the GL. They do not show that the GL itself is correct. Whether the GL agrees to the billing subledger is tested separately in D-5 (F01, F07).

## 4. Real-engagement note
In a live audit, the extract would be run by Internal Audit or observed being run, with the report parameters, run date and user captured, and the trial balance taken directly from the ERP rather than from Finance's working files.

## 5. Conclusion
The GL extract is complete and accurate: every entry balances, the trial balance agrees to the detail and rolls forward, and the entry numbering is continuous. **The GL data can be relied upon for the financial tests (D-5).**

**Preparer:** Keerthana Veeramreddy  **Reviewer:** Engagement lead (simulated), see A-5
