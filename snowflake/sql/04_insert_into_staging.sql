-- Now ill just repeat for all tables with a validation check

-- Listings code
INSERT INTO STAGING.STG_LISTINGS 
SELECT
    CAST(id AS NUMBER)                           AS listing_id,
    CAST(name AS STRING)                         AS listing_name,
    CAST(host_id AS NUMBER)                      AS host_id,
    CAST(host_name AS STRING)                    AS host_name,
    CAST(neighbourhood_group AS STRING)          AS neighbourhood_group,
    CAST(neighbourhood AS STRING)                AS neighbourhood,
    CAST(latitude AS FLOAT)                      AS latitude,
    CAST(longitude AS FLOAT)                     AS longitude,
    CAST(room_type AS STRING)                    AS room_type,

    /* important cleanup */
    TRY_CAST(NULLIF(price,'') AS NUMBER)         AS price,

    TRY_CAST(minimum_nights AS NUMBER)           AS minimum_nights,
    TRY_CAST(number_of_reviews AS NUMBER)        AS number_of_reviews,

    /* Handle DD-MM-YYYY safely */
    COALESCE(
        TRY_TO_DATE(last_review, 'YYYY-MM-DD'),
        TRY_TO_DATE(last_review, 'DD-MM-YYYY')
        ) AS last_review,

    TRY_CAST(reviews_per_month AS FLOAT)         AS reviews_per_month,
    TRY_CAST(calculated_host_listings_count AS NUMBER) AS calculated_host_listings_count,
    TRY_CAST(availability_365 AS NUMBER)         AS availability_365,
    TRY_CAST(number_of_reviews_ltm AS NUMBER)    AS number_of_reviews_ltm,

    CAST(license AS STRING)                      AS license

FROM RAW.RAW_LISTINGS;

-- Select Count(*) from STAGING.STG_LISTINGS;

-- Calendar code
INSERT INTO STAGING.STG_CALENDAR 
SELECT
    TRY_CAST(listing_id AS NUMBER)  AS listing_id,

    /* Explicit format prevents silent mis-parsing */
    
    COALESCE(
        TRY_TO_DATE(date, 'YYYY-MM-DD'),
        TRY_TO_DATE(date, 'DD-MM-YYYY')
    ) AS calendar_date,

    /* Boolean normalization */
    IFF(LOWER(available)='t',1,0)   AS is_available,


    TRY_CAST(minimum_nights AS NUMBER) AS minimum_nights,
    TRY_CAST(maximum_nights AS NUMBER) AS maximum_nights,

FROM RAW.RAW_CALENDAR;

-- Select Count(*) from STAGING.STG_CALENDAR;

-- Neighbourhoods code
INSERT INTO STAGING.STG_NEIGHBOURHOODS 
SELECT
    TRY_CAST(neighbourhood as STRING)       AS neighbourhood,
    TRY_CAST(neighbourhood_group as STRING) AS neighbourhood_group
FROM RAW.RAW_NEIGHBOURHOODS;

-- select count(*) from STAGING.STG_NEIGHBOURHOODS;

-- Reviews code
INSERT INTO STAGING.STG_REVIEWS 
SELECT
    CAST(listing_id AS NUMBER)          AS listing_id,
    
    COALESCE(
        TRY_TO_DATE(date, 'YYYY-MM-DD'),
        TRY_TO_DATE(date, 'DD-MM-YYYY')
    ) AS review_date

FROM RAW.RAW_REVIEWS;

Select Count(*) from STAGING.STG_REVIEWS;

-- Remove data and retain the table structure using the below.
-- TRUNCATE Table STAGING.STG_LISTINGS;
-- TRUNCATE Table STAGING.STG_REVIEWS;
-- TRUNCATE Table STAGING.STG_CALENDAR;
-- TRUNCATE Table STAGING.STG_NEIGHBOURHOODS;