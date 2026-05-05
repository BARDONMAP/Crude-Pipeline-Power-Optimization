-- Asset Registry Table DDL
-- Master Asset Registry - Pipeline segments with elevation profiles, pump stations, terminals, and DRA injection points

CREATE TABLE IF NOT EXISTS main.crude_pipeline_digital_twin.asset_registry (
    asset_id STRING NOT NULL,
    asset_type STRING NOT NULL,
    asset_name STRING,
    segment_start_milepost DECIMAL(10,2),
    segment_end_milepost DECIMAL(10,2),
    segment_length_miles DECIMAL(10,2),
    elevation_start_ft DECIMAL(10,2),
    elevation_end_ft DECIMAL(10,2),
    max_elevation_ft DECIMAL(10,2),
    diameter_inches DECIMAL(6,2),
    wall_thickness_inches DECIMAL(6,4),
    pipe_material STRING,
    specification_year INT,
    maop_psig INT NOT NULL,
    safe_operating_pressure_psig INT,
    min_backpressure_psig INT,
    max_flow_capacity_bpd DECIMAL(12,2),
    total_installed_hp INT,
    number_of_pumps INT,
    pump_type STRING,
    rated_flow_bpd DECIMAL(12,2),
    power_consumption_kw_per_pump DECIMAL(10,2),
    efficiency_curve_a DECIMAL(10,6),
    efficiency_curve_b DECIMAL(10,6),
    dra_injection_capable BOOLEAN,
    max_dra_injection_rate_ppm DECIMAL(8,2),
    in_service_date DATE,
    last_inspection_date DATE,
    CONSTRAINT pk_asset PRIMARY KEY (asset_id)
)
COMMENT 'Master Asset Registry - Pipeline segments with elevation profiles, pump stations, terminals, and DRA injection points';
