-- Tables for Staged Schema 

CREATE OR REPLACE TABLE STAGING.STG_LISTINGS AS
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
    TRY_TO_DATE(last_review,'DD-MM-YYYY')        AS last_review,

    TRY_CAST(reviews_per_month AS FLOAT)         AS reviews_per_month,
    TRY_CAST(calculated_host_listings_count AS NUMBER) AS calculated_host_listings_count,
    TRY_CAST(availability_365 AS NUMBER)         AS availability_365,
    TRY_CAST(number_of_reviews_ltm AS NUMBER)    AS number_of_reviews_ltm,

    CAST(license AS STRING)                      AS license

FROM RAW.RAW_LISTINGS;


CREATE OR REPLACE TABLE STAGING.STG_CALENDAR AS
SELECT
    TRY_CAST(listing_id AS NUMBER)  AS listing_id,

    /* Explicit format prevents silent mis-parsing */
    TRY_TO_DATE(date,'DD-MM-YYYY')  AS calendar_date,

    /* Boolean normalization */
    IFF(LOWER(available)='t',1,0)   AS is_available,


    TRY_CAST(minimum_nights AS NUMBER) AS minimum_nights,
    TRY_CAST(maximum_nights AS NUMBER) AS maximum_nights,

FROM RAW.RAW_CALENDAR;


CREATE OR REPLACE TABLE STAGING.STG_NEIGHBOURHOODS AS
SELECT
    TRY_CAST(neighbourhood as STRING)       AS neighbourhood,
    TRY_CAST(neighbourhood_group as STRING) AS neighbourhood_group
FROM RAW.RAW_NEIGHBOURHOODS;


CREATE OR REPLACE TABLE STAGING.STG_REVIEWS AS
SELECT
    CAST(listing_id AS NUMBER)          AS listing_id,
    TRY_TO_DATE(date,'DD-MM-YYYY')      AS review_date,
FROM RAW.RAW_REVIEWS;

-- End of Creating the Stages Schema tables. We have safely imported the data for further stuff

