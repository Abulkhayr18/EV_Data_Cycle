WITH base AS (
SELECT * FROM {{ ref('stg_Ev_stations') }}
)

SELECT
    state,
    COUNT(*)                                                AS total_stations,
    COUNT(CASE WHEN status_label = 'Active'   THEN 1 END)  AS active_stations,
    COUNT(CASE WHEN status_label = 'Planned'  THEN 1 END)  AS planned_stations,
    COUNT(CASE WHEN access_code = 'public'    THEN 1 END)  AS public_stations,
    COUNT(CASE WHEN access_code = 'private'   THEN 1 END)  AS private_stations,
    SUM(total_chargers)                                     AS total_chargers,
    SUM(ev_dc_fast_num)                                     AS total_dc_fast,
    SUM(ev_level2_evse_num)                                 AS total_level2,
    ROUND(AVG(total_chargers), 2)                           AS avg_chargers_per_station
FROM base
GROUP BY state
ORDER BY total_stations DESC