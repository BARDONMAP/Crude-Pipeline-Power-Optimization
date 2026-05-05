# Genie Space Configuration

## Space Metadata

* **Name**: Crude Pipeline Digital Twin - Power Optimization
* **Space ID**: `01f14828e3e21f33b1dc1c7291a06d5d`
* **Catalog**: `main`
* **Schema**: `crude_pipeline_digital_twin`
* **Monitoring URL**: `/genie/rooms/01f14828e3e21f33b1dc1c7291a06d5d/monitoring`

## Description

This space enables analysis and optimization of crude pipeline operations with a focus on power usage, batch scheduling, and drag reduction agent (DRA) effectiveness.

## Tables

The Genie Space includes 5 tables from the `main.crude_pipeline_digital_twin` schema:

### 1. asset_registry
* **Full Name**: `main.crude_pipeline_digital_twin.asset_registry`
* **Type**: MANAGED
* **Purpose**: Master Asset Registry - Pipeline segments with elevation profiles, pump stations, terminals, and DRA injection points
* **Primary Key**: `asset_id`
* **Schema**: See `schema/asset_registry.sql`

### 2. scada_telemetry
* **Full Name**: `main.crude_pipeline_digital_twin.scada_telemetry`
* **Type**: MANAGED
* **Purpose**: High-frequency SCADA telemetry from pump stations - 5 minute resolution
* **Primary Key**: `measurement_id`, `measurement_timestamp`
* **Partitioned By**: `measurement_date`
* **Schema**: See `schema/scada_telemetry.sql`
* **Top Joins**: Frequently joined with `electricity_pricing`

### 3. batch_schedule
* **Full Name**: `main.crude_pipeline_digital_twin.batch_schedule`
* **Type**: MANAGED
* **Purpose**: Crude batch schedule with grade properties and delivery commitments
* **Primary Key**: `batch_id`
* **Schema**: See `schema/batch_schedule.sql`

### 4. electricity_pricing
* **Full Name**: `main.crude_pipeline_digital_twin.electricity_pricing`
* **Type**: MANAGED
* **Purpose**: Time-of-use electricity pricing with peak shaving windows
* **Primary Key**: `pricing_id`
* **Partitioned By**: `pricing_date`
* **Schema**: See `schema/electricity_pricing.sql`
* **Top Joins**: Frequently joined with `scada_telemetry`

### 5. dra_injection_log
* **Full Name**: `main.crude_pipeline_digital_twin.dra_injection_log`
* **Type**: MANAGED
* **Purpose**: DRA injection log with effectiveness metrics by crude grade
* **Primary Key**: `injection_id`
* **Partitioned By**: `injection_date`
* **Schema**: See `schema/dra_injection_log.sql`

## Curated Questions

### Starter Questions
No starter questions configured.

### Benchmark Questions
No benchmark questions configured.

## Instructions

The space includes comprehensive instructions covering:
* Safety guardrails (slack line prevention, MAOP compliance, batch delivery priority)
* Power optimization strategy (peak shaving, DRA vs electricity tradeoff, off-peak operations)
* Crude grade properties and viscosity impact
* Data analysis patterns
* Answer formatting guidelines
* Critical terminology

See `INSTRUCTIONS.md` for the complete instruction set.

## Knowledge Snippets

No knowledge snippets configured.

## Configuration Notes

### Data Access
Configure the space with appropriate Run-As credentials to ensure users can access telemetry data, batch schedules, and pricing information.

### Query Performance
* Tables are partitioned by date fields for optimal query performance
* Use date filters when querying telemetry and pricing tables
* SCADA telemetry has 5-minute resolution - consider aggregating for longer time periods

### Safety Features
The space is designed with safety-first principles:
* Always validate pressure limits against min_backpressure_psig
* Check MAOP compliance before recommending flow rate changes
* Prioritize batch delivery commitments over cost optimization

### Cost Optimization
* Peak pricing windows: 2 PM - 6 PM
* Off-peak rates: $0.06-0.09/kWh
* On-peak rates: $0.18-0.24/kWh
* DRA effectiveness varies by crude grade viscosity

## Deployment Checklist

When deploying this Genie Space to a new workspace:

- [ ] Verify all 5 tables exist in Unity Catalog
- [ ] Confirm data is populated and up-to-date
- [ ] Configure Run-As credentials for data access
- [ ] Import instructions from `INSTRUCTIONS.md`
- [ ] Test sample queries across all tables
- [ ] Verify joins between scada_telemetry and electricity_pricing work
- [ ] Validate pressure safety calculations
- [ ] Test DRA effectiveness queries
- [ ] Add starter questions for common use cases
- [ ] Create benchmark questions for testing
- [ ] Configure appropriate warehouse for query execution

## Maintenance

### Regular Updates
* Keep electricity pricing data current
* Monitor SCADA telemetry data freshness (5-minute updates expected)
* Update batch schedules as new deliveries are scheduled
* Review DRA injection logs for effectiveness trends

### Instruction Updates
* Update crude grade properties if new grades are added
* Adjust peak pricing windows if utility rates change
* Refine safety thresholds based on operational experience
* Add new analysis patterns as use cases emerge

## Integration Points

### Data Sources
* SCADA system for real-time telemetry
* Batch planning system for delivery schedules
* Utility provider for electricity pricing
* DRA supplier for chemical injection logs

### Downstream Uses
* Dispatch decision support
* Cost optimization reporting
* Safety monitoring dashboards
* Performance analytics

## Support

For technical issues with:
* **Genie Space**: Contact Databricks support
* **Data model**: See `schema/` directory for table definitions
* **Business rules**: Review `INSTRUCTIONS.md`
* **Sample queries**: See README.md examples section
