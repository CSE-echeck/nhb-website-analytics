-- Rank successful requests for the homepage and HTML pages

SELECT
    request,
    COUNT(*) AS  request_count
FROM website_logs
WHERE status = 200
    AND ( 
        request LIKE 'GET /%.html HTTP/%'
        OR request LIKE 'GET / HTTP/%'
    )
GROUP BY request
ORDER BY request_count DESC
LIMIT 20;