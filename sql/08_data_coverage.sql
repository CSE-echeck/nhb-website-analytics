-- Check the time period covered by this export

SELECT
    MIN(timestamp) AS first_request_utc,
    MAX(timestamp) AS last_request_utc,
    COUNT(DISTINCT SUBSTR(timestamp, 1, 10)) AS calendar_dates_utc,
    COUNT(*) AS total_requests
FROM website_logs;