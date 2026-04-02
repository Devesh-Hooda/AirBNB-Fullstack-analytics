# Airbnb Full-Stack Analytics Platform

This project implements a comprehensive analytics platform for Airbnb data, enabling data-driven insights into accommodation performance, revenue optimization, and market trends across Hawaii's islands.

## Tech Stack Overview

The platform follows a modern data engineering architecture with the following sequential components:

### 1. Data Storage Layer (AWS S3)
- **Purpose**: Raw data lake storage for Airbnb datasets
- **Structure**:
  ```
  airbnb-data-lake/
  ├── raw/
  │   ├── calendar/     # Availability and pricing data
  │   ├── listings/     # Property details
  │   ├── neighbourhoods/ # Geographic data
  │   └── reviews/      # Guest feedback data
  └── tableau/          # Processed data for visualization
  ```
- **Integration**: Secure access via IAM roles and Snowflake storage integration

### 2. Data Warehousing (Snowflake)
- **Warehouse**: `AIRBNB_WH` (X-Small, auto-suspend enabled)
- **Database**: `AIRBNB_DB` with three-layer architecture:
  - **RAW Schema**: Direct data ingestion from S3
  - **STAGING Schema**: Cleaned and transformed data
  - **MART Schema**: Analytics-ready dimensional model

#### Data Pipeline Flow:
1. **Raw Ingestion**: CSV files loaded into RAW tables
2. **Staging Transformation**: Data cleaning, type conversion, deduplication
3. **Data Mart Creation**: Star schema with dimensions and facts
4. **Analytics Views**: Business-focused aggregations

### 3. Analytics & Visualization (Tableau)
- **Data Sources**: Exported views from Snowflake MART schema
- **Key Dashboards**: Revenue analysis, demand seasonality, location performance

## Analytics Framework

### Dimensional Model (Star Schema)
- **Dimensions**:
  - `DIM_DATE`: Time hierarchy (day, month, year, year-month)
  - `DIM_LOCATION`: Geographic hierarchy (neighbourhood, city)
  - `DIM_LISTING`: Property attributes (type, host, location)

- **Facts**:
  - `FACT_AVAILABILITY`: Night-level availability status
  - `FACT_BOOKINGS`: Night-level booking indicators
  - `FACT_REVIEWS`: Review counts by date
  - `FACT_LISTING_SNAPSHOT`: Current property metrics

### Key Performance Indicators (KPIs)

#### Revenue Metrics
- **Total Revenue**: Gross booking value by period/location
- **ADR (Average Daily Rate)**: Revenue per booked night
- **RevPAN (Revenue Per Available Night)**: Revenue efficiency metric
- **Occupancy Rate**: Booking percentage of available inventory

#### Demand & Performance Metrics
- **Available Nights**: Total inventory by period
- **Booked Nights**: Actual utilization
- **Listings Count**: Market supply by location
- **Average Price**: Market pricing trends

## Business Insights & Recommendations

### Revenue Performance Analysis

**Top Performing Markets (2025-2026 Data)**:
- **Honolulu**: Highest ADR ($1,942-$2,768) and total revenue dominance
- **Maui**: Strong occupancy rates (24-49%) with premium pricing
- **Kauai**: Consistent high occupancy (30-59%) with moderate ADR
- **Hawaii Island**: Largest inventory but variable performance

**Seasonal Revenue Patterns**:
- **Peak Season**: December-February (winter months) show highest occupancy
- **Shoulder Season**: March-May moderate performance
- **Low Season**: June-September reduced demand and rates

### Strategic Recommendations

#### 1. Dynamic Pricing Optimization
**Recommendation**: Implement AI-driven pricing models using historical ADR and occupancy data
- **Rationale**: Honolulu shows 40%+ ADR variance between peak/low seasons
- **Expected Impact**: 15-25% revenue increase through optimal rate setting
- **Implementation**: Use Tableau dashboards for real-time price monitoring

#### 2. Inventory Management
**Recommendation**: Focus expansion in high-RevPAN neighbourhoods
- **Top Opportunities**:
  - North Kona (Hawaii): $906 RevPAN, 43% occupancy
  - Primary Urban Center (Honolulu): $1,149 RevPAN, 37% occupancy
  - Lahaina (Maui): $472 RevPAN, 37% occupancy
- **Rationale**: These areas demonstrate efficient revenue generation
- **Expected Impact**: 20% portfolio revenue growth

#### 3. Seasonal Demand Balancing
**Recommendation**: Develop off-peak promotion strategies
- **Challenge**: June-September shows 60-70% occupancy drop in Kauai
- **Strategies**:
  - Summer package deals targeting families
  - Local event partnerships
  - Corporate group bookings
- **Expected Impact**: 10-15% occupancy improvement in low seasons

#### 4. Market Expansion Strategy
**Recommendation**: Prioritize Honolulu and Maui for new listings
- **Rationale**: Highest ADR and consistent demand
- **Data Insight**: Honolulu generates 40% of total revenue despite being one island
- **Expected Impact**: Accelerated market share growth

#### 5. Competitive Positioning
**Recommendation**: Differentiate by neighbourhood specialization
- **Premium Segment**: Focus on Honolulu's urban appeal
- **Adventure Segment**: Kauai's high occupancy suggests strong experiential value
- **Luxury Segment**: Maui's premium pricing indicates brand positioning opportunity
- **Budget Segment**: Hawaii Island's Puna district offers value-driven growth

### Operational Excellence Recommendations

#### Data Quality & Monitoring
- Implement automated data validation pipelines
- Set up alerting for occupancy rate anomalies
- Regular review of pricing competitiveness

#### Technology Scaling
- Consider Snowflake scaling for larger datasets
- Implement real-time data pipelines for dynamic pricing
- Add predictive analytics for demand forecasting

## Getting Started

### Prerequisites
- AWS account with S3 access
- Snowflake account with warehouse permissions
- Tableau Desktop/Server for visualization

### Setup Steps
1. **AWS Configuration**:
   - Create S3 bucket following `aws/s3_structure.md`
   - Configure IAM roles using provided policies
   - Upload raw Airbnb datasets

2. **Snowflake Setup**:
   - Run SQL scripts in order:
     - `01_warehouse_setup.sql` (infrastructure)
     - `02_insert_into_raw.sql` (data loading)
     - `03_staging_tables.sql` (staging creation)
     - `04_insert_into_staging.sql` (staging population)
     - `05_data_mart_create.sql` (dimensional model)
     - `06_final_views.sql` (analytics views)
     - `07_export_stage.sql` (Tableau export)

3. **Tableau Integration**:
   - Connect to exported CSV files in `tableau_ready_data/`
   - Build dashboards using provided KPIs

## Data Sources
- Airbnb public datasets for Hawaii islands
- Calendar availability and pricing data
- Listing attributes and host information
- Guest review patterns

## Architecture Benefits
- **Scalability**: Cloud-native infrastructure handles growing data volumes
- **Performance**: Snowflake's columnar storage enables fast analytics queries
- **Flexibility**: Star schema supports diverse business questions
- **Visualization**: Tableau integration provides intuitive business insights
- **Cost Efficiency**: Auto-suspend warehouse minimizes compute costs

This platform transforms raw Airbnb data into actionable business intelligence, enabling data-driven decisions for revenue optimization and market expansion strategies.