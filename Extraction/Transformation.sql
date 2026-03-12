CREATE TABLE ev_stations (
    access_code               VARCHAR(50),
    access_days_time          TEXT,
    access_days_time_fr       TEXT,
    access_detail_code        VARCHAR(50),
    bd_blends                 TEXT,
    bd_blends_fr              TEXT,
    cards_accepted            TEXT,
    city                      VARCHAR(100),
    cng_dispenser_num         INTEGER,
    cng_fill_type_code        VARCHAR(20),
    cng_psi                   TEXT,
    cng_renewable_source      TEXT,
    cng_total_compression     TEXT,
    cng_total_storage         TEXT,
    cng_vehicle_class         TEXT,
    date_last_confirmed       DATE,
    e85_blender_pump          TEXT,
    e85_other_ethanol_blends  TEXT,
    ev_connector_types        TEXT,
    ev_dc_fast_num            INTEGER,
    ev_level1_evse_num        INTEGER,
    ev_level2_evse_num        INTEGER,
    ev_network                VARCHAR(100),
    ev_network_web            TEXT,
    ev_other_evse             TEXT,
    ev_pricing                TEXT,
    ev_pricing_fr             TEXT,
    ev_renewable_source       TEXT,
    expected_date             TEXT,
    facility_type             VARCHAR(100),
    federal_agency_code       VARCHAR(50),
    federal_agency_id         TEXT,
    federal_agency_name       TEXT,
    fuel_type_code            VARCHAR(20),
    geocode_status            VARCHAR(20),
    groups_with_access_code   VARCHAR(50),
    groups_with_access_code_fr VARCHAR(50),
    hy_is_retail              TEXT,
    hy_pressures              TEXT,
    hy_standards              TEXT,
    hy_status_link            TEXT,
    intersection_directions   TEXT,
    intersection_directions_fr TEXT,
    latitude                  NUMERIC(15, 10),
    lng_renewable_source      TEXT,
    lng_vehicle_class         TEXT,
    longitude                 NUMERIC(15, 10),
    lpg_nozzle_types          TEXT,
    lpg_primary               TEXT,
    ng_fill_type_code         TEXT,
    ng_psi                    TEXT,
    ng_vehicle_class          TEXT,
    open_date                 DATE,
    owner_type_code           VARCHAR(20),
    plus4                     TEXT,
    postcode                  VARCHAR(20),
    restricted_access         TEXT,
    state                     CHAR(2),
    station_name              TEXT,
    station_phone             VARCHAR(50),
    status_code               CHAR(1),
    street_address            TEXT,
    updated_at                TIMESTAMP
);

-- Drop the table and recreate with no INTEGER columns
DROP TABLE ev_stations;

CREATE TABLE ev_stations (
    access_code               TEXT,
    access_days_time          TEXT,
    access_days_time_fr       TEXT,
    access_detail_code        TEXT,
    bd_blends                 TEXT,
    bd_blends_fr              TEXT,
    cards_accepted            TEXT,
    city                      TEXT,
    cng_dispenser_num         TEXT,
    cng_fill_type_code        TEXT,
    cng_psi                   TEXT,
    cng_renewable_source      TEXT,
    cng_total_compression     TEXT,
    cng_total_storage         TEXT,
    cng_vehicle_class         TEXT,
    date_last_confirmed       TEXT,
    e85_blender_pump          TEXT,
    e85_other_ethanol_blends  TEXT,
    ev_connector_types        TEXT,
    ev_dc_fast_num            TEXT,
    ev_level1_evse_num        TEXT,
    ev_level2_evse_num        TEXT,
    ev_network                TEXT,
    ev_network_web            TEXT,
    ev_other_evse             TEXT,
    ev_pricing                TEXT,
    ev_pricing_fr             TEXT,
    ev_renewable_source       TEXT,
    expected_date             TEXT,
    facility_type             TEXT,
    federal_agency_code       TEXT,
    federal_agency_id         TEXT,
    federal_agency_name       TEXT,
    fuel_type_code            TEXT,
    geocode_status            TEXT,
    groups_with_access_code   TEXT,
    groups_with_access_code_fr TEXT,
    hy_is_retail              TEXT,
    hy_pressures              TEXT,
    hy_standards              TEXT,
    hy_status_link            TEXT,
    intersection_directions   TEXT,
    intersection_directions_fr TEXT,
    latitude                  TEXT,
    lng_renewable_source      TEXT,
    lng_vehicle_class         TEXT,
    longitude                 TEXT,
    lpg_nozzle_types          TEXT,
    lpg_primary               TEXT,
    ng_fill_type_code         TEXT,
    ng_psi                    TEXT,
    ng_vehicle_class          TEXT,
    open_date                 TEXT,
    owner_type_code           TEXT,
    plus4                     TEXT,
    postcode                  TEXT,
    restricted_access         TEXT,
    state                     TEXT,
    station_name              TEXT,
    station_phone             TEXT,
    status_code               TEXT,
    street_address            TEXT,
    updated_at                TEXT
);

SELECT COUNT(*) FROM ev_stations;

ALTER TABLE ev_stations
  DROP COLUMN access_days_time_fr,
  DROP COLUMN bd_blends,
  DROP COLUMN bd_blends_fr,
  DROP COLUMN cng_dispenser_num,
  DROP COLUMN cng_fill_type_code,
  DROP COLUMN cng_psi,
  DROP COLUMN cng_renewable_source,
  DROP COLUMN cng_total_compression,
  DROP COLUMN cng_total_storage,
  DROP COLUMN cng_vehicle_class,
  DROP COLUMN e85_blender_pump,
  DROP COLUMN e85_other_ethanol_blends,
  DROP COLUMN ev_pricing_fr,
  DROP COLUMN hy_is_retail,
  DROP COLUMN hy_pressures,
  DROP COLUMN hy_standards,
  DROP COLUMN hy_status_link,
  DROP COLUMN intersection_directions_fr,
  DROP COLUMN lng_renewable_source,
  DROP COLUMN lng_vehicle_class,
  DROP COLUMN lpg_nozzle_types,
  DROP COLUMN lpg_primary,
  DROP COLUMN ng_fill_type_code,
  DROP COLUMN ng_psi,
  DROP COLUMN ng_vehicle_class,
  DROP COLUMN plus4,
  DROP COLUMN fuel_type_code;  -- only 1 value: 'ELEC', no info

SELECT * FROM ev_stations;

DELETE FROM ev_stations WHERE latitude = 'latitude';

-- Numeric
ALTER TABLE ev_stations
  ALTER COLUMN latitude TYPE NUMERIC(15,10) USING NULLIF(latitude,'')::NUMERIC,
  ALTER COLUMN longitude TYPE NUMERIC(15,10) USING NULLIF(longitude,'')::NUMERIC,
  ALTER COLUMN ev_dc_fast_num TYPE INTEGER USING NULLIF(ev_dc_fast_num,'')::INTEGER,
  ALTER COLUMN ev_level1_evse_num TYPE INTEGER USING NULLIF(ev_level1_evse_num,'')::INTEGER,
  ALTER COLUMN ev_level2_evse_num TYPE INTEGER USING NULLIF(ev_level2_evse_num,'')::INTEGER;

-- Dates
ALTER TABLE ev_stations
  ALTER COLUMN open_date TYPE DATE USING NULLIF(open_date,'')::DATE,
  ALTER COLUMN date_last_confirmed TYPE DATE USING NULLIF(date_last_confirmed,'')::DATE,
  ALTER COLUMN updated_at TYPE TIMESTAMP USING NULLIF(updated_at,'')::TIMESTAMP;

-- status_code: E=Active, P=Planned, T=Temporarily Unavailable
ALTER TABLE ev_stations ADD COLUMN status_label TEXT;
UPDATE ev_stations SET status_label = CASE status_code
  WHEN 'E' THEN 'Active'
  WHEN 'P' THEN 'Planned'
  WHEN 'T' THEN 'Temporarily Unavailable'
END;

-- owner_type_code
ALTER TABLE ev_stations ADD COLUMN owner_type_label TEXT;
UPDATE ev_stations SET owner_type_label = CASE owner_type_code
  WHEN 'P'  THEN 'Private'
  WHEN 'T'  THEN 'Tribal Government'
  WHEN 'SG' THEN 'State Government'
  WHEN 'LG' THEN 'Local Government'
  WHEN 'FG' THEN 'Federal Government'
  WHEN 'J'  THEN 'Joint (Government & Private)'
  ELSE 'Unknown'
END;

ALTER TABLE ev_stations
  ADD COLUMN has_j1772       BOOLEAN DEFAULT FALSE,
  ADD COLUMN has_chademo     BOOLEAN DEFAULT FALSE,
  ADD COLUMN has_j1772combo  BOOLEAN DEFAULT FALSE,
  ADD COLUMN has_tesla       BOOLEAN DEFAULT FALSE,
  ADD COLUMN has_nema520     BOOLEAN DEFAULT FALSE;

UPDATE ev_stations SET
  has_j1772      = ev_connector_types LIKE '%J1772%',
  has_chademo    = ev_connector_types LIKE '%CHADEMO%',
  has_j1772combo = ev_connector_types LIKE '%J1772COMBO%',
  has_tesla      = ev_connector_types LIKE '%TESLA%',
  has_nema520    = ev_connector_types LIKE '%NEMA520%';

UPDATE ev_stations SET
  ev_network    = NULLIF(ev_network, ''),
  facility_type = NULLIF(facility_type, ''),
  owner_type_code = NULLIF(owner_type_code, ''),
  restricted_access = NULLIF(restricted_access, ''),
  station_phone = NULLIF(station_phone, '');