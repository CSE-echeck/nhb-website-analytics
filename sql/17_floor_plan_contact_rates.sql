WITH filtered_pages AS (
    SELECT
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
),
floor_plan_pairs AS (
    SELECT
        request,
        ipAddress,
        userAgent,
        MAX(
            CASE WHEN EXISTS (
                SELECT 1
                FROM filtered_pages AS contact
                WHERE contact.ipAddress = floor.ipAddress
                  AND contact.userAgent = floor.userAgent
                  AND contact.request LIKE 'GET /contact.html HTTP/%'
                  AND contact.request_time > floor.request_time
                  AND contact.request_time <= floor.request_time + (30.0 / 1440)
            ) THEN 1 ELSE 0 END
        ) AS had_later_contact
    FROM filtered_pages AS floor
    WHERE request LIKE 'GET /floor-plans/%.html HTTP/%'
    GROUP BY request, ipAddress, userAgent
)
SELECT
    request,
    COUNT(*) AS audience_pairs,
    SUM(had_later_contact) AS contact_pairs,
    ROUND(
        100.0 * SUM(had_later_contact) / COUNT(*),
        1
    ) AS contact_overlap_pct
FROM floor_plan_pairs
GROUP BY request
ORDER BY audience_pairs DESC, request ASC;