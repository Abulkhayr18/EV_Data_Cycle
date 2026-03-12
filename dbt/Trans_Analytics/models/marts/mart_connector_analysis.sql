WITH base AS (
    SELECT * FROM {{ ref('stg_Ev_stations') }}
)

SELECT
    COUNT(*)                                        AS total_stations,
    COUNT(CASE WHEN has_j1772     THEN 1 END)       AS j1772_count,
    COUNT(CASE WHEN has_chademo   THEN 1 END)       AS chademo_count,
    COUNT(CASE WHEN has_j1772combo THEN 1 END)      AS ccs_count,
    COUNT(CASE WHEN has_tesla     THEN 1 END)       AS tesla_count,
    ROUND(COUNT(CASE WHEN has_j1772 THEN 1 END)     * 100.0 / COUNT(*), 1) AS j1772_pct,
    ROUND(COUNT(CASE WHEN has_chademo THEN 1 END)   * 100.0 / COUNT(*), 1) AS chademo_pct,
    ROUND(COUNT(CASE WHEN has_j1772combo THEN 1 END)* 100.0 / COUNT(*), 1) AS ccs_pct,
    ROUND(COUNT(CASE WHEN has_tesla THEN 1 END)     * 100.0 / COUNT(*), 1) AS tesla_pct
FROM base