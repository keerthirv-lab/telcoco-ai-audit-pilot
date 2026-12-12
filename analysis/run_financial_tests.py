"""D-5 Financial audit tests: run sql/04_financial_tests.sql locally (TelcoCo, fictional data).

Run from the repository root:
    pip install duckdb
    python3 analysis/run_financial_tests.py

The SQL is written for BigQuery (same file the Colab notebook runs). DuckDB runs it locally on
data/*.csv. Three BigQuery-only functions are translated before running:
    EXTRACT(DAYOFWEEK FROM x)  ->  (EXTRACT(DOW FROM x) + 1)   (BigQuery 1 = Sunday)
    REGEXP_CONTAINS(x, r'p')   ->  regexp_matches(x, 'p')
    INT64 / STRING types       ->  BIGINT / VARCHAR
Writes outputs/financial/<test>.csv and prints a summary.
"""
import glob
import os
import re

import duckdb

con = duckdb.connect()
con.execute("CREATE SCHEMA telcoco_audit")
for path in sorted(glob.glob("data/*.csv")):
    table = os.path.splitext(os.path.basename(path))[0]
    con.execute(f"CREATE VIEW telcoco_audit.{table} AS SELECT * FROM read_csv_auto('{path}', header=true)")


def to_duckdb(sql):
    sql = re.sub(r"EXTRACT\(DAYOFWEEK FROM ([^)]+)\)", r"(EXTRACT(DOW FROM \1) + 1)", sql)
    sql = re.sub(r"REGEXP_CONTAINS\(([^,]+), r'([^']*)'\)", r"regexp_matches(\1, '\2')", sql)
    sql = re.sub(r"\bINT64\b", "BIGINT", sql)
    sql = re.sub(r"\bAS STRING\b", "AS VARCHAR", sql)
    return sql


text = open("sql/04_financial_tests.sql").read()
parts = re.split(r"(?m)^-- ((?:T|V|F)\d+[a-z]?)\. (.*)$", text)
os.makedirs("outputs/financial", exist_ok=True)
print(f"{'Test':5} {'Rows':>5} {'$ amount':>12}  Description")
for i in range(1, len(parts), 3):
    tid, title, body = parts[i], parts[i + 1].strip(), parts[i + 2]
    sql = body.split(";")[0].strip()
    rel = con.execute(to_duckdb(sql))
    cols = [d[0] for d in rel.description]
    rows = rel.fetchall()
    with open(f"outputs/financial/{tid}.csv", "w") as f:
        f.write(",".join(cols) + "\n")
        for r in rows:
            f.write(",".join("" if v is None else (f'"{v}"' if "," in str(v) else str(v)) for v in r) + "\n")
    dollars = ""
    if "amount" in cols and rows:
        dollars = f"${sum(r[cols.index('amount')] or 0 for r in rows):,.2f}"
    print(f"{tid:5} {len(rows):5} {dollars:>12}  {title[:80]}")
