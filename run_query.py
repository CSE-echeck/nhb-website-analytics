import sqlite3
import sys
from pathlib import Path

project_folder = Path(__file__).resolve().parent
database_name = (
    sys.argv[2]
    if len(sys.argv) > 2
    else "website_analytics.db"
)

database_path = project_folder / "data" / database_name

if not database_path.is_file():
    raise FileNotFoundError(f"Database not found: {database_path}")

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