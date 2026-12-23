# runs every query in sql/ on data/hr.db, prints the result and saves it to outputs/
# usage: python src/run_sql.py        (all queries)
#        python src/run_sql.py 03     (just one)
import os
import sqlite3
import sys
from glob import glob

import pandas as pd

only = sys.argv[1] if len(sys.argv) > 1 else ""
os.makedirs("outputs", exist_ok=True)
pd.set_option("display.width", 150)

con = sqlite3.connect("data/hr.db")
for path in sorted(glob("sql/*.sql")):
    name = os.path.basename(path)[:-4]
    if only not in name:
        continue
    with open(path, encoding="utf-8") as f:
        result = pd.read_sql_query(f.read(), con)
    result.to_csv(f"outputs/{name}.csv", index=False)
    print(f"\n=== {name} ===")
    print(result.to_string(index=False))
con.close()
