-- Inspect browser and crawler descriptions for floor-plan requests
SELECT
    userAgent,
    COUNT(*) AS request_count
FROM website_logs
WHERE status = 200
    AND request LIKE 'GET /floor-plans/%.html HTTP/%'
GROUP BY userAgent
ORDER BY request_count DESC
LIMIT 15