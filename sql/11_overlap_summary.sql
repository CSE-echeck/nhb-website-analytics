WITH filtered_pages AS (
    SELECT
        ipAddress,
        request
    FROM website_logs
    WHERE status = 200
      AND LOWER(COALESCE(userAgent, '')) NOT LIKE '%bot%'
      AND LOWER(COALESCE(userAgent, '')) NOT LIKE '%crawler%'
      AND LOWER(COALESCE(userAgent, '')) NOT LIKE '%spider%'
)
SELECT
    COUNT(DISTINCT ipAddress) AS floor_plan_and_contact_ips
FROM filtered_pages
WHERE request LIKE 'GET /floor-plans/%.html HTTP/%'
  AND ipAddress IN (
      SELECT ipAddress
      FROM filtered_pages
      WHERE request LIKE 'GET /contact.html HTTP/%'
  );