"""Create the SQLite database used by the SQL files.

Run from the project root:  python sql/build_database.py
"""
import sqlite3
import pandas as pd

df = pd.read_csv("data/credit_risk_clean.csv")

conn = sqlite3.connect("credit_risk.db")
df.to_sql("loans", conn, index=False, if_exists="replace")

rows = conn.execute("SELECT COUNT(*) FROM loans").fetchone()[0]
print(f"Table loans created: {rows} rows")
conn.close()
