With CTE AS (
    Select
    TO_Timestamp(STARTED_AT) as Timestamp,
    Date(TO_Timestamp(STARTED_AT)) as DATE_STARTED_AT,
    HOUR(TO_Timestamp(STARTED_AT)) as HOUR_STARTED_AT,

    CASE WHEN DAYNAME(TO_Timestamp(STARTED_AT)) in ('Sat','Sun') Then 'WEEKEND' ELSE 'BUSINESS DAY' END as DAY_TYPE,

    CASE WHEN Month(TO_Timestamp(STARTED_AT)) in (12,1,2) Then 'WINTER'
         WHEN Month(TO_Timestamp(STARTED_AT)) in (3,4,5) Then 'SPRING'
         WHEN Month(TO_Timestamp(STARTED_AT)) in (6,7,8) Then 'SUMMER' ELSE 'AUTUMN' END as STATION_OF_YEAR

    From {{ source('DEMO', 'BIKE') }}
    where STARTED_AT !='started_at'
)

select * from CTE