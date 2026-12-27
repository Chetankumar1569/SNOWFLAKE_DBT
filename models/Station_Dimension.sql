WITH BIKE AS (
    select Distinct
    START_STATIO_ID as STATION_ID,
    START_STATION_NAME as STATION_NAME,
    START_LAT as STATION_LAT,
    START_LNG as STATION_LNG
    FROM {{ ref('stg_bike') }}
)

select *
From BIKE