-- SCADA Telemetry Table DDL
-- High-frequency SCADA telemetry from pump stations - 5 minute resolution

CREATE TABLE IF NOT EXISTS main.crude_pipeline_digital_twin.scada_telemetry (
    measurement_id STRING NOT NULL,
    measurement_timestamp TIMESTAMP NOT NULL,
    measurement_date DATE NOT NULL,
    asset_id STRING NOT NULL,
    suction_pressure_psig DECIMAL(10,2),
    discharge_pressure_psig DECIMAL(10,2),
    flow_rate_bpd DECIMAL(12,2),
    flow_velocity_fps DECIMAL(8,2),
    pump_rpm DECIMAL(10,2),
    pump_vibration_mils DECIMAL(8,3),
    bearing_temp_f DECIMAL(8,2),
    power_kw DECIMAL(10,2),
    operational_status STRING,
    pump_number INT,
    data_quality_flag STRING,
    CONSTRAINT pk_measurement PRIMARY KEY (measurement_id, measurement_timestamp)
)
PARTITIONED BY (measurement_date)
COMMENT 'High-frequency SCADA telemetry from pump stations - 5 minute resolution';
