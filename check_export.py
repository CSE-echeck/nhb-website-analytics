import csv
from collections import Counter
from datetime import datetime
from pathlib import Path

project_folder = Path(__file__).resolve().parent
csv_path = (
    project_folder / "data" / "raw"
    / "website_logs_7days_2026-12-16.csv"
)

with csv_path.open(newline="", encoding="utf-8-sig") as file:
    reader = csv.DictReader(file)
    print("Columns:", reader.fieldnames)
    rows = list(reader)

print("Total Rows:", len(rows))

timestamps = []
invalid_timestamps = 0

for row in rows:
    try:
        timestamp = datetime.fromisoformat(
            row["timestamp"].replace("Z", "+00:00")
        )
        timestamps.append(timestamp)
    except (ValueError, TypeError):
        invalid_timestamps += 1

if timestamps:
    print("First request:", min(timestamps))
    print("Last request:", max(timestamps))
    print("Time covered:", max(timestamps) - min(timestamps))

    daily_counts = Counter(
        timestamp.date() for timestamp in timestamps
    )

    print("\nRequests per UTC date:")
    for date, count in sorted(daily_counts.items()):
        print(date, count)

print("Invalid or missing timestamps:", invalid_timestamps)

print("\nMissing or blank values per column:")

for column in rows[0]:
    missing_count = sum(
        1 for row in rows
        if row[column] is None or row[column].strip() == ""
    )
    print(f"{column}: {missing_count}")

record_counts = Counter(
    tuple(sorted(row.items())) for row in rows
)

duplicate_extras = sum(
    count - 1 for count in record_counts.values()
    if count > 1
)

print("\nRepeated identical records beyond the first:", duplicate_extras)