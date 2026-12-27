WITH BIKE AS (
    select 
    RIDE_ID,
    RIDEABLE_TYPE,
    Date(To_Timestamp(STARTED_AT)) as TRIP_DATE,
    START_STATIO_ID as START_STATION_ID,
    END_STATION_ID,
    MEMBER_CSUAL as MEMBER_CASUAL,
    TIMESTAMPDIFF(SECOND,To_Timestamp(STARTED_AT),To_Timestamp(ENDED_AT)) as TRIP_DURATION
    From {{ source('DEMO', 'BIKE') }}
    where STARTED_AT !='started_at'
    
)

Select *
From BIKE