-- DRA Injection Log Table DDL
-- DRA injection log with effectiveness metrics by crude grade

CREATE TABLE IF NOT EXISTS main.crude_pipeline_digital_twin.dra_injection_log (
    injection_id STRING NOT NULL,
    injection_timestamp TIMESTAMP NOT NULL,
    injection_date DATE NOT NULL,
    asset_id STRING NOT NULL,
    dra_rate_ppm DECIMAL(8,2),
    dra_product_type STRING,
    batch_id STRING,
    crude_grade STRING,
    friction_reduction_pct DECIMAL(6,2),
    power_savings_kw DECIMAL(10,2),
    CONSTRAINT pk_injection PRIMARY KEY (injection_id)
)
PARTITIONED BY (injection_date)
COMMENT 'DRA injection log with effectiveness metrics by crude grade';
