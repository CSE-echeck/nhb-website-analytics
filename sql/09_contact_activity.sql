SELECT
    COUNT(*) AS contact_requests,
    COUNT(DISTINCT ipAddress) AS distinct_ips
FROM website_logs
WHERE status = 200
    AND request LIKE 'Get /contact.html HTTP/%'
    AND LOWER(COALESCE(userAgent, '')) NOT LIKE '%bot%'
    AND LOWER(COALESCE(userAgent, '')) NOT LIKE '%crawler%'
    AND LOWER(COALESCE(userAgent, '')) NOT LIKE '%spider%';