-- Electricity Pricing Table DDL
-- Time-of-use electricity pricing with peak shaving windows

CREATE TABLE IF NOT EXISTS main.crude_pipeline_digital_twin.electricity_pricing (
    pricing_id STRING NOT NULL,
    pricing_timestamp TIMESTAMP NOT NULL,
    pricing_date DATE NOT NULL,
    hour_of_day INT,
    price_per_kwh_usd DECIMAL(10,6),
    pricing_tier STRING,
    is_peak_window BOOLEAN,
    CONSTRAINT pk_pricing PRIMARY KEY (pricing_id)
)
PARTITIONED BY (pricing_date)
COMMENT 'Time-of-use electricity pricing with peak shaving windows';
