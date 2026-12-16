SELECT
    COUNT(*) AS contact_requests,
    COUNT(DISTINCT ipAddress) AS distinct_ips,
    COUNT(DISTINCT userAgent) AS distinct_browser_descriptions
FROM website_logs
WHERE status = 200
    AND request LIKE 'GET /contact.html HTTP/%'
    AND TRIM(COALESCE(ipAddress, "")) <> ''
    AND TRIM(COALESCE(userAgent, "")) <> ''
    AND LOWER(userAgent) NOT LIKE '%bot%'
    AND LOWER(userAgent) NOT LIKE '%crawler%'
    AND LOWER(userAgent) NOT LIKE '%spider%'