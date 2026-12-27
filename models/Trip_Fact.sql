WITH BIKE AS (
    select 
    RIDE_ID,
    Date(To_Timestamp(STARTED_AT)) as TRIP_DATE,
    START_STATIO_ID as START_STATION_ID,
    END_STATION_ID,
    MEMBER_CSUAL as MEMBER_CASUAL,
    TIMESTAMPDIFF(SECOND,To_Timestamp(STARTED_AT),To_Timestamp(ENDED_AT)) as TRIP_DURATION
    FROM {{ ref('stg_bike') }}
    
)

Select *
From BIKE