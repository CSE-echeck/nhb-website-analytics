WITH floor_plan_pairs AS (
    SELECT DISTINCT
        request,
        ipAddress,
        userAgent
    FROM website_logs
    WHERE status = 200
      AND request LIKE 'GET /floor-plans/%.html HTTP/%'
      AND TRIM(COALESCE(ipAddress, '')) <> ''
      AND TRIM(COALESCE(userAgent, '')) <> ''
      AND LOWER(userAgent) NOT LIKE '%bot%'
      AND LOWER(userAgent) NOT LIKE '%crawler%'
      AND LOWER(userAgent) NOT LIKE '%spider%'
)
SELECT
    request,
    COUNT(*) AS distinct_ip_browser_pairs
FROM floor_plan_pairs
GROUP BY request
ORDER BY distinct_ip_browser_pairs DESC, request ASC;