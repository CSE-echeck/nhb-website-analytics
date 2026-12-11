WITH filtered_pages AS (
    SELECT
        ipAddress,
        request,
        timestamp
    FROM website_logs
    WHERE status = 200
      AND LOWER(COALESCE(userAgent, '')) NOT LIKE '%bot%'
      AND LOWER(COALESCE(userAgent, '')) NOT LIKE '%crawler%'
      AND LOWER(COALESCE(userAgent, '')) NOT LIKE '%spider%'
)
SELECT
    COUNT(DISTINCT floor.ipAddress) AS ips_with_floor_plan_before_contact
FROM filtered_pages AS floor
JOIN filtered_pages AS contact
  ON floor.ipAddress = contact.ipAddress
 AND floor.timestamp < contact.timestamp
WHERE floor.request LIKE 'GET /floor-plans/%.html HTTP/%'
  AND contact.request LIKE 'GET /contact.html HTTP/%';