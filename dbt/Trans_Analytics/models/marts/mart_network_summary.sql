WITH base AS (
    SELECT * FROM {{ ref('stg_Ev_stations') }}
)

SELECT
    ev_network,
    COUNT(*)                                                AS total_stations,
    SUM(total_chargers)                                     AS total_chargers,
    SUM(ev_dc_fast_num)                                     AS dc_fast_chargers,
    SUM(ev_level2_evse_num)                                 AS level2_chargers,
    COUNT(CASE WHEN has_tesla     THEN 1 END)               AS tesla_compatible,
    COUNT(CASE WHEN has_chademo   THEN 1 END)               AS chademo_compatible,
    COUNT(CASE WHEN has_j1772combo THEN 1 END)              AS ccs_compatible,
    COUNT(CASE WHEN has_j1772     THEN 1 END)               AS j1772_compatible,
    COUNT(CASE WHEN access_code = 'public' THEN 1 END)      AS public_stations,
    ROUND(AVG(total_chargers), 2)                           AS avg_chargers
FROM base
GROUP BY ev_network
ORDER BY total_stations DESC