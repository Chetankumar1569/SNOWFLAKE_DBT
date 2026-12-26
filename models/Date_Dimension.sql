With CTE AS (
    Select
    TO_Timestamp(STARTED_AT) as Timestamp,
    Date(TO_Timestamp(STARTED_AT)) as DATE_STARTED_AT,
    HOUR(TO_Timestamp(STARTED_AT)) as HOUR_STARTED_AT,

    {{day_type('STARTED_AT')}} as DAY_TYPE,

    {{get_season('STARTED_AT')}} as STATION_OF_YEAR



    From {{ source('DEMO', 'BIKE') }}
    where STARTED_AT !='started_at'
)

select * from CTE