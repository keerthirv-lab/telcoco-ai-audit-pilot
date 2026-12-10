"""D-4 Efficiency and effectiveness analytics (TelcoCo, fictional data).

Run from the repository root:  python3 analysis/efficiency_analytics.py
Reads data/*.csv and writes outputs/efficiency/*.csv plus a printed summary.
"""
import csv
import os
import statistics
from collections import Counter, defaultdict
from datetime import date

MONTHS = ["2026-07", "2026-08", "2026-09"]


def read(path):
    with open(path, newline="") as f:
        return list(csv.DictReader(f))


def write(path, header, rows):
    with open(path, "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(header)
        w.writerows(rows)


credits = read("data/credits.csv")
tickets = {t["ticket_id"]: t for t in read("data/tickets.csv")}
reps = {r["rep_id"]: r for r in read("data/reps.csv")}
issued = [c for c in credits if c["transaction_type"] == "CREDIT"]
total = sum(float(c["amount"]) for c in credits)
os.makedirs("outputs/efficiency", exist_ok=True)

# E1 Credit dollars by reason code and month (root-cause view)
by_reason = defaultdict(lambda: defaultdict(float))
count_reason = Counter()
for c in credits:
    reason = c["reason_code"] or "(blank)"
    by_reason[reason][c["credit_date"][:7]] += float(c["amount"])
    count_reason[reason] += 1
rows = []
for reason in sorted(by_reason, key=lambda r: -sum(by_reason[r].values())):
    amt = sum(by_reason[reason].values())
    rows.append([reason, count_reason[reason]] + [round(by_reason[reason][m], 2) for m in MONTHS]
                + [round(amt, 2), round(100 * amt / total, 1)])
write("outputs/efficiency/E1_reason_code_by_month.csv",
      ["reason_code", "credits"] + MONTHS + ["total_amount", "pct_of_total"], rows)

# E2 Repeat credits: accounts with 2+ BILLING_ERROR credits, and accounts with 3+ credits of any kind
be = defaultdict(list)
per_account = defaultdict(list)
for c in issued:
    per_account[c["account_id"]].append(c)
    if c["reason_code"] == "BILLING_ERROR":
        be[c["account_id"]].append(c)
repeat_be = {a: v for a, v in be.items() if len(v) >= 2}
write("outputs/efficiency/E2_repeat_billing_error_accounts.csv",
      ["account_id", "billing_error_credits", "amount"],
      sorted([[a, len(v), round(sum(float(c["amount"]) for c in v), 2)] for a, v in repeat_be.items()],
             key=lambda r: -r[2]))
repeat3 = {a: v for a, v in per_account.items() if len(v) >= 3}

# E3 Cycle time: ticket opened to credit issued (same account only)
days = []
for c in issued:
    t = tickets.get(c["ticket_id"])
    if t and t["account_id"] == c["account_id"]:
        days.append((date.fromisoformat(c["credit_date"]) - date.fromisoformat(t["opened_date"])).days)
days.sort()

# E4 Approval mix and automation use
mix = Counter()
mix_amt = defaultdict(float)
for c in issued:
    k = "auto" if c["approval_type"] == "auto" else ("manual, supervisor approved" if c["approver_id"] else "manual, within rep limit")
    mix[k] += 1
    mix_amt[k] += float(c["amount"])
write("outputs/efficiency/E4_approval_mix.csv", ["path", "credits", "amount"],
      [[k, mix[k], round(mix_amt[k], 2)] for k in mix])
small = [c for c in issued if float(c["amount"]) <= 50]
small_auto = sum(c["approval_type"] == "auto" for c in small)

# E5 Outage credits by region and month
outage = defaultdict(float)
for c in issued:
    if c["reason_code"] == "OUTAGE":
        outage[(reps[c["rep_id"]]["region"], c["credit_date"][:7])] += float(c["amount"])
regions = sorted({r for r, _ in outage})
write("outputs/efficiency/E5_outage_by_region_month.csv", ["region"] + MONTHS,
      [[r] + [round(outage[(r, m)], 2) for m in MONTHS] for r in regions])

print(f"Population: {len(credits)} credits, ${total:,.2f}")
for r in rows:
    print(f"E1 {r[0]:<14} {r[1]:>5} credits  ${r[-2]:>10,.2f}  {r[-1]}%")
print(f"E2 accounts with 2+ BILLING_ERROR credits: {len(repeat_be)}, "
      f"${sum(float(c['amount']) for v in repeat_be.values() for c in v):,.2f}")
print(f"E2 accounts with 3+ credits: {len(repeat3)} of {len(per_account)} credited accounts, "
      f"${sum(float(c['amount']) for v in repeat3.values() for c in v):,.2f}")
print(f"E3 cycle time (days): n={len(days)} median={statistics.median(days)} "
      f"p90={days[int(0.9 * len(days))]} max={days[-1]}")
print(f"E4 approval mix: {dict(mix)}; credits <= $50: {len(small)}, auto-approved {small_auto} "
      f"({100 * small_auto / len(small):.1f}%)")
print(f"E5 outage credits by region/month written; supervisors approving: "
      f"{len({c['approver_id'] for c in issued if c['approver_id']})}")
