import csv
import sqlite3
from pathlib import Path

project_folder = Path(__file__).resolve().parent
csv_path = (
    project_folder / "data" / "raw"
    / "website_logs_7days_2026-12-16.csv"
)
database_path = (
    project_folder / "data" / "website_analytics_extended.db"
)

with csv_path.open(newline="", encoding="utf-8-sig") as file:
    reader = csv.DictReader(file)
    print("Columns:", reader.fieldnames)

    first_row = next(reader, None)
    print("First request:", first_row["request"] if first_row else "CSV is empty")

connection = sqlite3.connect(database_path)

connection.execute("""
                   CREATE TABLE IF NOT EXISTS website_logs (
                       status INTEGER,
                       ipAddress TEXT,
                       host TEXT,
                       request TEXT,
                       userAgent TEXT,
                       countryCode TEXT,
                       sizeBytes INTEGER,
                       durationMs REAL,
                       timestamp TEXT
                   );
                """)


with csv_path.open(newline="", encoding="utf-8-sig") as file:
    reader = csv.DictReader(file)

    with connection:
        connection.execute("DELETE FROM website_logs;")

        connection.executemany("""
            INSERT INTO website_logs (
                status, ipAddress, host, request, userAgent,
                countryCode, sizeBytes, durationMs, timestamp
                )
                VALUES (
                    :status, :ipAddress, :host, :request, :userAgent,
                    :countryCode, :sizeBytes, :durationMs, :timestamp
                );
                """, reader)

row_count = connection.execute(
    "SELECT COUNT(*) FROM website_logs;"
).fetchone()[0]

print(f"Imported {row_count} rows into website_logs.")

connection.close()