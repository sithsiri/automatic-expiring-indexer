import mysql.connector
import os
from dotenv import load_dotenv

load_dotenv()

conn = mysql.connector.connect(
    host=os.getenv("MYSQL_HOST"),
    port=3306,
    user=os.getenv("MYSQL_USER"),
    password=os.getenv("MYSQL_ROOT_PASSWORD"),
    database=os.getenv("MYSQL_DATABASE"),
    allow_local_infile=True
)

cursor = conn.cursor()

tables = [
    "region", "nation", "supplier", "customer",
    "part", "partsupp", "orders", "lineitem"
]

cursor.execute("SET FOREIGN_KEY_CHECKS=0")

for table in tables:
    print(f"Truncating {table}...")
    cursor.execute(f"TRUNCATE TABLE {table}")

for table in tables:
    path = f"/tpch_data/{table}.tbl"
    print(f"Loading {table}...")
    cursor.execute(f"""
        LOAD DATA INFILE '{path}'
        INTO TABLE {table}
        FIELDS TERMINATED BY '|'
        LINES TERMINATED BY '\\n'
    """)
    conn.commit()
    print(f"  ✅ {table} done")
    
cursor.execute("SET FOREIGN_KEY_CHECKS = 1")
cursor.close()
conn.close()
print("🎉 All tables loaded!")