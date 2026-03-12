WITH source AS (
    SELECT * FROM workspace.default.ev_stations
),

cleaned AS (
    SELECT
        station_name,
        street_address,
        city,
        state,
        postcode,
        CAST(latitude AS DOUBLE)      AS latitude,
        CAST(longitude AS DOUBLE)     AS longitude,
        access_code,
        status_code,
        status_label,
        ev_connector_types,
        COALESCE(ev_network, 'Unknown') AS ev_network,
        COALESCE(ev_level1_evse_num, 0) AS ev_level1_evse_num,
        COALESCE(ev_level2_evse_num, 0) AS ev_level2_evse_num,
        COALESCE(ev_dc_fast_num, 0)     AS ev_dc_fast_num,
        COALESCE(ev_level1_evse_num, 0) +
        COALESCE(ev_level2_evse_num, 0) +
        COALESCE(ev_dc_fast_num, 0)     AS total_chargers,
        facility_type,
        owner_type_code,
        owner_type_label,
        ev_pricing,
        has_j1772,
        has_chademo,
        has_j1772combo,
        has_tesla,
        CAST(open_date AS DATE)         AS open_date,
        CAST(date_last_confirmed AS DATE) AS date_last_confirmed,
        CAST(updated_at AS TIMESTAMP)   AS updated_at,
        YEAR(open_date)                 AS open_year,
        DATEDIFF(CURRENT_DATE, CAST(open_date AS DATE)) AS days_since_open
    FROM source
    WHERE station_name IS NOT NULL
)

SELECT * FROM cleaned