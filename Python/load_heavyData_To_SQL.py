import pandas as pd
from sqlalchemy import create_engine
import os

engine = create_engine(
    "mssql+pyodbc://localhost/ContosoDEPI?driver=ODBC+Driver+17+for+SQL+Server&trusted_connection=yes",
    fast_executemany=True
)


folder = r"C:\Users\zeiad\OneDrive\Desktop\New folder"


tables = [
    "fact_vOnlineSales",
    "fact_vReturns",
    "fact_vStoreSales"
]

for table in tables:

    file_path = os.path.join(folder, table + ".parquet")

    print(f"\nLoading {table}...")

    df = pd.read_parquet(file_path)

    total_rows = len(df)

    print(f"Rows found: {total_rows}")

    for start in range(0, total_rows, 500):

        end = min(start + 500, total_rows)

        chunk = df.iloc[start:end]

        chunk.to_sql(
            table,
            engine,
            if_exists="append",
            index=False
        )

        print(f"{table}: {end}/{total_rows}")

    print(f"Finished {table}")

print("\nALL TABLES LOADED SUCCESSFULLY")