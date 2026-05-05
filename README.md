# Crude Pipeline Digital Twin - Power Optimization

> Databricks Genie Space for crude oil pipeline dispatchers to minimize combined electricity and DRA costs while ensuring safe delivery of batch commitments.

## Overview

This Databricks solution enables analysis and optimization of crude pipeline operations with a focus on:
- **Power Usage Optimization**: Minimize electricity costs during peak pricing windows
- **Batch Scheduling**: Track and optimize crude batch deliveries
- **DRA Effectiveness**: Measure drag reduction agent impact on friction and power savings
- **Safety Guardrails**: Maintain critical pressure limits and MAOP compliance

## Genie Space Details

* **Space ID**: `01f14828e3e21f33b1dc1c7291a06d5d`
* **Catalog**: `main`
* **Schema**: `crude_pipeline_digital_twin`
* **Tables**: 5 core tables (see [Data Model](#data-model))

## Capabilities

### Power Optimization
* Track real-time SCADA pump station telemetry to assess power consumption, pump health, and flow metrics
* Analyze electricity pricing data to identify peak shaving opportunities (2 PM - 6 PM windows)
* Compare DRA chemical costs vs electricity savings for different crude grades

### Batch Operations
* Monitor crude batch schedules, grade properties, and delivery performance vs commitments
* Track batch progress by milepost with viscosity and API gravity data
* Prioritize high-priority batches (priority_level = 1) for on-time delivery

### Safety Monitoring
* Track asset registry details including pipeline segments, pump stations, and operational attributes
* Monitor pressure limits to prevent slack line conditions (especially Segment 3, milepost 150-225)
* Ensure discharge pressure stays ≤80% of MAOP

### DRA Analysis
* Measure DRA injection effectiveness on friction reduction and power savings by crude grade and asset
* Analyze DRA ROI: compare power savings vs chemical costs
* Track optimal DRA dosing for different crude viscosities (WCS, WTI, BRENT, BAKKEN)

## Limitations

* Does not provide predictive maintenance or failure forecasting analytics
* Lacks direct integration with external weather, market demand, or regulatory data
* Batch and operational analyses are limited to recorded telemetry and schedules
* Real-time adjustments must be externally managed

## Data Model

### Core Tables

1. **asset_registry** - Master Asset Registry
   - Pipeline segments with elevation profiles
   - Pump stations with capacity and power specifications
   - DRA injection points and capabilities
   - MAOP and minimum backpressure limits

2. **scada_telemetry** - Real-time Operations (5-minute resolution)
   - Pump station measurements: pressure, flow, power consumption
   - Pump health indicators: RPM, vibration, bearing temperature
   - Operational status flags
   - Partitioned by measurement_date

3. **batch_schedule** - Crude Batch Tracking
   - Batch properties: crude grade, volume, viscosity, API gravity
   - Current location: milepost start/end position
   - Delivery commitments: estimated vs actual delivery, deadlines
   - Priority levels for dispatch decisions

4. **electricity_pricing** - Time-of-Use Pricing
   - Hourly electricity rates ($/kWh)
   - Peak window flags (2 PM - 6 PM)
   - Pricing tiers: OFF_PEAK, SHOULDER, ON_PEAK
   - Partitioned by pricing_date

5. **dra_injection_log** - DRA Performance
   - DRA injection rates (PPM) and product types
   - Friction reduction percentages by crude grade
   - Power savings (kW) from DRA treatment
   - Linked to batch_id and asset_id

## Key Concepts

### Slack Line Prevention
Slack line occurs when column separation happens at high elevation points, causing catastrophic damage. The minimum backpressure must be maintained at all times, especially in Segment 3 (milepost 150-225, elevation 1,700 ft).

### Peak Shaving Strategy
During peak electricity windows (2 PM - 6 PM), costs are 2-3× higher ($0.18-0.24/kWh). Two optimization options:
1. **Slow Flow**: Reduce active pumps, use line pack as buffer (check slack line risk!)
2. **Increase DRA**: Maintain flow with less pumping power (higher chemical cost)

### DRA vs Electricity Tradeoff
Higher viscosity crudes need more DRA for the same friction reduction:
- **WCS** (180 cSt): 80-120 PPM DRA → 35-45% friction reduction
- **WTI** (11.5 cSt): 40-60 PPM DRA → 20-30% friction reduction

### Crude Grade Properties
| Grade | Viscosity (cSt) | Impact |
|-------|----------------|---------|
| WCS | 180 | Highest pumping power, most DRA-responsive |
| BRENT | 13.2 | Moderate |
| WTI | 11.5 | Moderate |
| BAKKEN | 8.8 | Lowest pumping power, least DRA needed |

## Example Questions

### Power Cost Analysis
* "What was the total power cost during peak hours yesterday?"
* "Compare power consumption ON_PEAK vs OFF_PEAK for the last week"
* "Which pump stations consumed the most electricity this month?"

### DRA Effectiveness
* "What is the DRA ROI for WCS batches in the last 30 days?"
* "Show friction reduction percentage by crude grade"
* "Calculate power savings from DRA vs chemical costs"

### Safety Checks
* "Are there any suction pressures below minimum backpressure?"
* "Show discharge pressures >95% of safe operating limit"
* "Which segments have the highest slack line risk?"

### Batch Operations
* "Which high-priority batches are behind schedule?"
* "Show batch progress by milepost for current deliveries"
* "Calculate average delivery time by crude grade"

### Pumping Efficiency
* "What is the barrels per kilowatt-hour efficiency by crude grade?"
* "Show power consumption trends by pump station over time"
* "Compare pump efficiency across all stations"

## Repository Structure

```
Crude-Pipeline-Power-Optimization/
├── README.md                      # This file
├── SPACE_CONFIG.md               # Detailed Genie Space configuration
├── INSTRUCTIONS.md               # Business rules and safety guardrails
├── schema/                       # Table DDL definitions
│   ├── asset_registry.sql
│   ├── scada_telemetry.sql
│   ├── batch_schedule.sql
│   ├── electricity_pricing.sql
│   └── dra_injection_log.sql
├── notebooks/                    # Demo notebooks
└── dashboards/                   # Sample dashboards
```

## Setup Instructions

### Prerequisites
* Databricks workspace with Unity Catalog enabled
* Genie Spaces feature enabled
* Access to `main.crude_pipeline_digital_twin` schema

### Creating the Space

1. Navigate to Genie Spaces in your Databricks workspace
2. Create a new Genie Space with name: "Crude Pipeline Digital Twin - Power Optimization"
3. Add all 5 tables from `main.crude_pipeline_digital_twin` schema
4. Copy the instructions from `INSTRUCTIONS.md` into the space's general instructions
5. Configure Run-As credentials for appropriate data access

### Table Setup

If tables don't exist, run the DDL scripts in the `schema/` directory:

```sql
-- Execute each file in order
USE CATALOG main;
CREATE SCHEMA IF NOT EXISTS crude_pipeline_digital_twin;
USE SCHEMA crude_pipeline_digital_twin;

-- Run each schema/*.sql file
```

## Usage Guidelines

### Always Include in Answers
* Safety context (slack line risk, MAOP status)
* Units: BPD (barrels/day), kW, $/kWh, PPM, psig
* Time windows (peak vs off-peak)
* Cost impact in $/hour or $/day
* Batch delivery status if relevant

### Flag Immediately
* Suction pressure < min_backpressure_psig
* Discharge pressure >95% of safe_operating_pressure_psig
* Batches approaching delivery_deadline with insufficient progress
* Power costs >$500/hour during peak windows

## Terminology

* **BPD**: Barrels Per Day
* **DRA**: Drag Reducing Agent (polymer that reduces pipeline friction)
* **PPM**: Parts Per Million (DRA concentration)
* **cSt**: Centistokes (viscosity unit)
* **Slack Line**: Loss of pressure causing column separation
* **Line Pack**: Volume of crude stored under pressure in pipe
* **MAOP**: Maximum Allowable Operating Pressure (psig)
* **SCADA**: Supervisory Control and Data Acquisition

## Architecture

This solution leverages Databricks to demonstrate how midstream operators can optimize crude pipeline operations:

* **Unity Catalog**: Centralized data governance for operational data
* **Genie Spaces**: Natural language interface for dispatchers and operators
* **Delta Lake**: Real-time telemetry storage with time-travel capabilities
* **Databricks SQL**: Ad-hoc analysis and dashboarding
* **Lakehouse Monitoring**: Data quality checks on critical telemetry

## Contributing

When adding new features or knowledge:
1. Update table schemas in `schema/` directory
2. Document business rules in `INSTRUCTIONS.md`
3. Update example questions in this README
4. Test queries in the Genie Space before committing

## License

Demo project for Databricks customers in the energy/midstream sector.

## Contact

For questions about this solution or to schedule a demo:
* cameron.masilionis@databricks.com
* Visit: https://databricks.com/solutions/industries/energy
