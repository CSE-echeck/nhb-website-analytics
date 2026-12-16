WITH filtered_pages AS (
    SELECT
        rowid AS request_id,
        ipAddress,
        userAgent,
        request,
        julianday(timestamp) AS request_time
    FROM website_logs
    WHERE status = 200
      AND TRIM(COALESCE(ipAddress, '')) <> ''
      AND TRIM(COALESCE(userAgent, '')) <> ''
      AND LOWER(userAgent) NOT LIKE '%bot%'
      AND LOWER(userAgent) NOT LIKE '%crawler%'
      AND LOWER(userAgent) NOT LIKE '%spider%'
      AND (
          request LIKE 'GET /%.html HTTP/%'
          OR request LIKE 'GET / HTTP/%'
      )
)
SELECT
    previous.request AS preceding_page,
    COUNT(DISTINCT contact.request_id) AS contact_requests_preceded
FROM filtered_pages AS contact
JOIN filtered_pages AS previous
  ON previous.ipAddress = contact.ipAddress
 AND previous.userAgent = contact.userAgent
 AND previous.request_time < contact.request_time
 AND previous.request_time >= contact.request_time - (30.0 / 1440)
WHERE contact.request LIKE 'GET /contact.html HTTP/%'
  AND previous.request NOT LIKE 'GET /contact.html HTTP/%'
GROUP BY previous.request
ORDER BY contact_requests_preceded DESC, preceding_page ASC;