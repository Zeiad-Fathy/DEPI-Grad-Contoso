import pandas as pd
from sqlalchemy import create_engine
import os

engine = create_engine(
    "mssql+pyodbc://localhost/ContosoDEPI?driver=ODBC+Driver+17+for+SQL+Server&trusted_connection=yes"
)

folder = r"C:\Users\zeiad\OneDrive\Desktop\New folder"

tables = [
    "dim_vAcquisitionChannel",
    "dim_vCustomer",
    "dim_vDate",
    "dim_vProduct",
    "dim_vPromotion",
    "dim_vReturnReason",
    "dim_vStore",
    "fact_vCustomerAcquisition",
    "fact_vMarketingSpend",
    "fact_vOnlineSales",
    "fact_vReturns",
    "fact_vStoreSales"
]

for table in tables:
    file_path = os.path.join(folder, table + ".parquet")

    print(f"Loading {table}...")

    df = pd.read_parquet(file_path)

    df.to_sql(
        table,
        engine,
        if_exists="append",
        index=False
    )

    print(f"Loaded {len(df)} rows into {table}")

print("Done!")