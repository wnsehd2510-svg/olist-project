from pathlib import Path
import sqlite3
import pandas as pd

base_dir = Path(__file__).resolve().parent.parent
data_dir = base_dir / "data"
db_path = base_dir / "olist.db"

conn = sqlite3.connect(db_path)

tables = {
    "orders": "olist_orders_dataset",
    "order_items": "olist_order_items_dataset",
    "customers": "olist_customers_dataset",
}

for table_name, base_name in tables.items():
  csv_path = data_dir / f"{base_name}.csv"
  if not csv_path.exists():
    csv_path = data_dir / base_name
  df = pd.read_csv(csv_path)
  df.to_sql(table_name, conn, if_exists="replace", index=False)
  print(f"{table_name} 적재 완료 ({len(df)}행)")

conn.close()
print(f"DB 생성 완료: {db_path}")