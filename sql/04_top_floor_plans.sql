SELECT
    request,
    COUNT(*) AS request_count
FROM website_logs
WHERE status = 200
    AND request LIKE 'GET /floor-plans/%.html HTTP/%'
GROUP BY request
ORDER BY request_count DESC, request ASC