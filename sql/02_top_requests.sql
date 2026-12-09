-- Find the 20 most frequently recorded requests

SELECT
    request,
    COUNT(*) AS request_count
FROM website_logs
GROUP BY request
ORDER BY request_count DESC
LIMIT 20;