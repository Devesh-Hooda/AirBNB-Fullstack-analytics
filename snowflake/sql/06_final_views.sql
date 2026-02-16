USE WAREHOUSE AIRBNB_WH;
USE DATABASE AIRBNB_DB;

CREATE OR REPLACE VIEW MART.V_DEMAND_SEASONALITY_MONTHLY AS
SELECT
    d.year_month,
    l.neighbourhood_group           AS city,

    SUM(a.available_night)          AS available_nights,
    SUM(b.booked_night)             AS booked_nights,

    ROUND(
        SUM(b.booked_night) 
        / NULLIF(SUM(a.available_night), 0),
        4
    )                               AS occupancy_rate

FROM MART.FACT_AVAILABILITY a
JOIN MART.FACT_BOOKINGS b
  ON a.listing_id = b.listing_id
 AND a.date       = b.date
JOIN MART.DIM_DATE d
  ON a.date = d.date
JOIN MART.DIM_LISTING l
  ON a.listing_id = l.listing_id

GROUP BY
    d.year_month,
    l.neighbourhood_group;








CREATE OR REPLACE VIEW MART.V_REVENUE_MONTHLY AS
SELECT
    d.year_month,
    l.neighbourhood_group           AS city,

    SUM(b.booked_night * s.price)  AS total_revenue,
    SUM(b.booked_night)            AS booked_nights,
    SUM(a.available_night)         AS available_nights,

    ROUND(
        SUM(b.booked_night * s.price)
        / NULLIF(SUM(b.booked_night), 0),
        2
    )                               AS adr,

    ROUND(
        SUM(b.booked_night * s.price)
        / NULLIF(SUM(a.available_night), 0),
        2
    )                               AS revpan,

    ROUND(
        SUM(b.booked_night)
        / NULLIF(SUM(a.available_night), 0),
        4
    )                               AS occupancy_rate

FROM MART.FACT_BOOKINGS b
JOIN MART.FACT_AVAILABILITY a
  ON a.listing_id = b.listing_id
 AND a.date       = b.date
JOIN MART.FACT_LISTING_SNAPSHOT s
  ON b.listing_id = s.listing_id
JOIN MART.DIM_DATE d
  ON b.date = d.date
JOIN MART.DIM_LISTING l
  ON b.listing_id = l.listing_id

GROUP BY
    d.year_month,
    l.neighbourhood_group;







CREATE OR REPLACE VIEW MART.V_LOCATION_PERFORMANCE AS
SELECT
    l.neighbourhood,
    l.neighbourhood_group           AS city,

    COUNT(DISTINCT l.listing_id)    AS listings_count,

    AVG(s.price)                    AS avg_price,

    SUM(a.available_night)          AS available_nights,
    SUM(b.booked_night)             AS booked_nights,

    ROUND(
        SUM(b.booked_night)
        / NULLIF(SUM(a.available_night), 0),
        4
    )                               AS occupancy_rate,

    SUM(b.booked_night * s.price)   AS total_revenue,

    ROUND(
        SUM(b.booked_night * s.price)
        / NULLIF(SUM(a.available_night), 0),
        2
    )                               AS revpan

FROM MART.DIM_LISTING l
JOIN MART.FACT_AVAILABILITY a
  ON l.listing_id = a.listing_id
JOIN MART.FACT_BOOKINGS b
  ON a.listing_id = b.listing_id
 AND a.date       = b.date
JOIN MART.FACT_LISTING_SNAPSHOT s
  ON l.listing_id = s.listing_id

GROUP BY
    l.neighbourhood,
    l.neighbourhood_group;


-- WE VALIDATE STUFF ONCE USING SELECT , comment out when done
SELECT * FROM MART.V_DEMAND_SEASONALITY_MONTHLY LIMIT 10;
SELECT * FROM MART.V_REVENUE_MONTHLY LIMIT 10;
SELECT * FROM MART.V_LOCATION_PERFORMANCE LIMIT 10;

-- SELECT * FROM MART.FACT_AVAILABILITY LIMIT 10;
