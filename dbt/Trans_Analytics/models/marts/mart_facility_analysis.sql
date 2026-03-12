WITH base AS (
    SELECT * FROM {{ ref('stg_Ev_stations') }}
)

SELECT
    COALESCE(facility_type, 'Unknown')      AS facility_type,
    COUNT(*)                                AS total_stations,
    SUM(total_chargers)                     AS total_chargers,
    COUNT(CASE WHEN access_code = 'public'  THEN 1 END) AS public_count,
    COUNT(CASE WHEN access_code = 'private' THEN 1 END) AS private_count,
    ROUND(AVG(total_chargers), 2)           AS avg_chargers,
    SUM(ev_dc_fast_num)                     AS dc_fast_total
FROM base
GROUP BY facility_type
ORDER BY total_stations DESC