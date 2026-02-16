USE WAREHOUSE AIRBNB_WH;
USE DATABASE AIRBNB_DB;
USE SCHEMA MART;

-- Dimension tables here {Date, Location, Listing}

CREATE OR REPLACE TABLE MART.DIM_DATE AS
SELECT DISTINCT
    calendar_date                      AS date,
    EXTRACT(DAY FROM calendar_date)    AS day,
    EXTRACT(MONTH FROM calendar_date)  AS month,
    EXTRACT(YEAR FROM calendar_date)   AS year,
    TO_CHAR(calendar_date,'YYYY-MM')   AS year_month,
    DAYOFWEEK(calendar_date)           AS day_of_week,
FROM STAGING.STG_CALENDAR
WHERE calendar_date IS NOT NULL;

-- Use this for the checking part of data if its inserted correctly. 
-- SELECT * FROM MART.DIM_DATE LIMIT 50;

CREATE OR REPLACE TABLE MART.DIM_LOCATION AS
SELECT DISTINCT
    neighbourhood_group AS city,
    neighbourhood
FROM STAGING.STG_NEIGHBOURHOODS
WHERE neighbourhood IS NOT NULL;

-- SELECT * FROM MART.DIM_LOCATION LIMIT 50;

CREATE OR REPLACE TABLE MART.DIM_LISTING AS
SELECT DISTINCT
    listing_id,
    listing_name,
    host_id,
    host_name,
    room_type,
    neighbourhood,
    neighbourhood_group,
    latitude,
    longitude,
    minimum_nights,
    license
FROM STAGING.STG_LISTINGS
WHERE listing_id IS NOT NULL;

-- SELECT * FROM MART.DIM_LISTING LIMIT 50;



-- Fact tables ahead {Availability, } >.<

CREATE OR REPLACE TABLE MART.FACT_AVAILABILITY AS
SELECT
    c.listing_id,
    c.calendar_date        AS date,
    1                      AS available_night,
    c.is_available
FROM STAGING.STG_CALENDAR c
WHERE c.calendar_date IS NOT NULL;

-- SELECT * FROM MART.FACT_AVAILABILITY LIMIT 50;

CREATE OR REPLACE TABLE MART.FACT_BOOKINGS AS
SELECT
    listing_id,
    calendar_date          AS date,
    IFF(is_available = 0,1,0) AS booked_night
FROM STAGING.STG_CALENDAR
WHERE calendar_date IS NOT NULL;

-- SELECT * FROM MART.FACT_BOOKINGS LIMIT 50;

CREATE OR REPLACE TABLE MART.FACT_REVIEWS AS
SELECT
    listing_id,
    review_date AS date,
    1           AS review_count
FROM STAGING.STG_REVIEWS
WHERE review_date IS NOT NULL;

-- SELECT * FROM MART.FACT_REVIEWS LIMIT 50;

CREATE OR REPLACE TABLE MART.FACT_LISTING_SNAPSHOT AS
SELECT
    listing_id,
    price,
    availability_365,
    number_of_reviews,
    reviews_per_month,
    calculated_host_listings_count,
    number_of_reviews_ltm
FROM STAGING.STG_LISTINGS
WHERE listing_id IS NOT NULL;

-- SELECT * FROM MART.FACT_LISTING_SNAPSHOT LIMIT 50;

