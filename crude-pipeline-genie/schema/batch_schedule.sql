-- Batch Schedule Table DDL
-- Crude batch schedule with grade properties and delivery commitments

CREATE TABLE IF NOT EXISTS main.crude_pipeline_digital_twin.batch_schedule (
    batch_id STRING NOT NULL,
    crude_grade STRING NOT NULL,
    batch_volume_bbls DECIMAL(12,2),
    api_gravity DECIMAL(6,2),
    viscosity_cst DECIMAL(10,3),
    density_lbs_per_gal DECIMAL(6,3),
    current_milepost_start DECIMAL(10,2),
    current_milepost_end DECIMAL(10,2),
    injection_timestamp TIMESTAMP,
    estimated_delivery_timestamp TIMESTAMP,
    actual_delivery_timestamp TIMESTAMP,
    delivery_deadline TIMESTAMP,
    priority_level INT,
    batch_status STRING,
    CONSTRAINT pk_batch PRIMARY KEY (batch_id)
)
COMMENT 'Crude batch schedule with grade properties and delivery commitments';
