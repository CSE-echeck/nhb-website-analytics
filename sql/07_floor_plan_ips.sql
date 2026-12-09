SELECT
    request,
    COUNT(*) AS request_count,
    COUNT(DISTINCT ipAddress) AS distinct_ips
FROM website_logs
WHERE status = 200
    AND request LIKE 'GET /floor-plans/%.html HTTP/%'
    AND LOWER(COALESCE(userAgent, '')) NOT LIKE '%bot%'
    AND LOWER(COALESCE(userAgent, '')) NOT LIKE '%crawler%'
    AND LOWER(COALESCE(userAgent, '')) NOT LIKE '%spider%'
GROUP BY request
ORDER BY request_count DESC, request ASC;