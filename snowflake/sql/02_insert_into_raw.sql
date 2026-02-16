USE WAREHOUSE AIRBNB_WH;
USE DATABASE AIRBNB_DB;
-- Now we Copy data from the External Stage

CREATE OR REPLACE STAGE RAW.airbnb_raw_stage
  URL = '<your-s3-bucket-url>'
  STORAGE_INTEGRATION = s3_integration
  FILE_FORMAT = (
      TYPE = CSV
      SKIP_HEADER = 1
      FIELD_OPTIONALLY_ENCLOSED_BY = '"'
  );
  
LIST @RAW.airbnb_raw_stage;

--------------------------------------------
USE SCHEMA RAW;

COPY INTO RAW_NEIGHBOURHOODS
FROM @airbnb_raw_stage/neighbourhoods/neighbourhoods.csv
ON_ERROR = 'CONTINUE';

-- Use these statements to validate if you did everything correct
-- Select count(*) from RAW_NEIGHBOURHOODS;
-- Select * from RAW_NEIGHBOURHOODS;

COPY INTO RAW_LISTINGS
FROM @airbnb_raw_stage/listings/listings.csv
ON_ERROR = 'CONTINUE';

-- Select count(*) from RAW_LISTINGS;
-- select * from RAW_LISTINGS limit 100;

COPY INTO RAW_CALENDAR
FROM @airbnb_raw_stage/calendar/calendar.csv
ON_ERROR = 'CONTINUE';

-- Select Count(*) from RAW_CALENDAR;
-- Select * from RAW_CALENDAR limit 100;

COPY INTO RAW_REVIEWS
from @airbnb_raw_stage/reviews/reviews.csv
ON_ERROR = 'CONTINUE';AIRBNB_DB