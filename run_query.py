import sqlite3
import sys
from pathlib import Path

project_folder = Path(__file__).resolve().parent
database_path = project_folder / "data" / "website_analytics.db"

query_path = project_folder / sys.argv[1]
query = query_path.read_text(encoding="utf-8-sig")

connection = sqlite3.connect(database_path)

try:
    cursor = connection.execute(query)

    column_names = [column[0] for column in cursor.description]
    print(" | ".join(column_names))

    for row in cursor:
        print(" | ".join(str(value) for value in row))
finally:
    connection.close()