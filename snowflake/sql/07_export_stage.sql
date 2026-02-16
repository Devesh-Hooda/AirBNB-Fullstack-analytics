USE WAREHOUSE AIRBNB_WH;
USE DATABASE AIRBNB_DB;

CREATE OR REPLACE STAGE MART.analytics_export_stage
  URL = '<your-s3-bucket-url>'
  STORAGE_INTEGRATION = s3_integration
  FILE_FORMAT = (
    TYPE = CSV
    FIELD_DELIMITER = ','
    FIELD_OPTIONALLY_ENCLOSED_BY = '"'
    NULL_IF = ('NULL', 'null')
    COMPRESSION = NONE  -- Adjust compression as needed (e.g., GZIP, BZIP2) or just dont whatever u need
  );

-- Use this to check where the allowed locations are in S3
-- DESC INTEGRATION s3_integration;


COPY INTO @MART.analytics_export_stage/demand_seasonality/v_demand_seasonality_monthly.csv
FROM (
    SELECT *
    FROM MART.V_DEMAND_SEASONALITY_MONTHLY
)
SINGLE = TRUE
HEADER = TRUE
OVERWRITE = TRUE;


COPY INTO @MART.analytics_export_stage/revenue/v_revenue_monthly.csv
FROM (
    SELECT *
    FROM MART.V_REVENUE_MONTHLY
)
SINGLE = TRUE
HEADER = TRUE
OVERWRITE = TRUE;

COPY INTO @MART.analytics_export_stage/location/v_location_performance.csv
FROM (
    SELECT *
    FROM MART.V_LOCATION_PERFORMANCE
)
SINGLE = TRUE
HEADER = TRUE
OVERWRITE = TRUE;


-- Final check whether the file exists and everything works or not.
LIST @MART.analytics_export_stage;

