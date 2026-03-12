WITH base AS (
    SELECT * FROM {{ ref('stg_Ev_stations') }}
    WHERE open_year IS NOT NULL
      AND open_year BETWEEN 1990 AND 2024
)

SELECT
    open_year,
    COUNT(*)                                AS stations_opened,
    SUM(total_chargers)                     AS chargers_added,
    SUM(COUNT(*)) OVER (
        ORDER BY open_year
    )                                       AS cumulative_stations,
    SUM(SUM(total_chargers)) OVER (
        ORDER BY open_year
    )                                       AS cumulative_chargers
FROM base
GROUP BY open_year
ORDER BY open_year