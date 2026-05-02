import mysql.connector
import os
from dotenv import load_dotenv

load_dotenv()

conn = mysql.connector.connect(
    host=os.getenv("MYSQL_HOST"),
    user=os.getenv("MYSQL_USER"),
    password=os.getenv("MYSQL_ROOT_PASSWORD"),
    database=os.getenv("MYSQL_DATABASE")
)

cursor = conn.cursor()

# Get all auto-created indexes
cursor.execute("""
    SELECT table_name, index_name
    FROM information_schema.statistics
    WHERE table_schema = %s
      AND index_name LIKE 'idx_auto_%'
""", (os.getenv("MYSQL_DATABASE"),))

indexes = cursor.fetchall()

print(f"Found {len(indexes)} indexes to drop...\n")

for table, index in indexes:
    try:
        sql = f"ALTER TABLE `{table}` DROP INDEX `{index}`"
        print(sql)
        cursor.execute(sql)
    except Exception as e:
        print(f"Skipping {index}: {e}")

conn.commit()
cursor.close()
conn.close()

print("\n✅ All auto indexes dropped!")