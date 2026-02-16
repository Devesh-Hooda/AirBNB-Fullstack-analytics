CREATE OR REPLACE WAREHOUSE AIRBNB_WH
WITH
    WAREHOUSE_SIZE = 'XSMALL'
    AUTO_SUSPEND = 60
    AUTO_RESUME = TRUE
    INITIALLY_SUSPENDED = TRUE;
-- Use this to drop the wh to start fresh
-- Drop Warehouse AIRBNB_WH;

Create or REPLACE Database AIRBNB_DB;
-- Use this to drop the Db to start fresh
-- Drop Database AIRBNB_DB;

CREATE OR REPLACE STORAGE INTEGRATION s3_integration
  TYPE = EXTERNAL_STAGE
  STORAGE_PROVIDER = S3
  ENABLED = TRUE
  STORAGE_AWS_ROLE_ARN = '<role-arn>'
  STORAGE_ALLOWED_LOCATIONS = ('s3://<my-bucket-name>/');
-- Use the next line to drop the storage integration to start again if needed
-- Drop STORAGE INTEGRATION s3_integration;  

DESC STORAGE INTEGRATION s3_integration;
-- We use this to actually get the External ID and AWS integration ID which are to be placed in AWS IAM role
-- Specifically STORAGE_AWS_IAM_USER_ARN | STORAGE_AWS_EXTERNAL_ID
-- But before anything we now create the Schemas and all

-- Schemas are just declared nothin else
CREATE OR REPLACE SCHEMA AIRBNB_DB.RAW;
CREATE OR REPLACE SCHEMA AIRBNB_DB.STAGING;
CREATE OR REPLACE SCHEMA AIRBNB_DB.MART;

-- Tables fpr Raw Schema
CREATE OR REPLACE TABLE RAW.RAW_LISTINGS (
    id string,
    name string,
    host_id STRING,
    host_name STRING,
    neighbourhood_group STRING,
    neighbourhood STRING,
    latitude STRING,
    longitude STRING,
    room_type STRING,
    price STRING,
    minimum_nights STRING,
    number_of_reviews STRING,
    last_review STRING,
    reviews_per_month STRING,
    calculated_host_listings_count STRING,
    availability_365 STRING,
    number_of_reviews_ltm STRING,
    license STRING
);

CREATE OR REPLACE TABLE RAW.RAW_CALENDAR (
    listing_id STRING,
    date STRING,
    available STRING,
    price STRING,
    adjusted_price STRING,
    minimum_nights STRING,
    maximum_nights STRING
);

CREATE OR REPLACE TABLE RAW.RAW_NEIGHBOURHOODS (
    neighbourhood STRING,
    neighbourhood_group STRING
);

CREATE OR REPLACE TABLE RAW.RAW_REVIEWS (
    listing_id STRING,
    date STRING
);

-- End of the Creation of Raw Table part.


