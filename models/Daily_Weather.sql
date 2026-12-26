WITH Daily_Weather AS (
    SELECT 
    date(TIME) as Daily_Weather,
    WEATHER,
    TEMP,
    PRESSURE,
    HUMIDITY,
    CLOUDS
    FROM {{ source('DEMO', 'WEATHER') }}
),

Daily_Weather_Aggr as (
    Select
    Daily_Weather,
    WEATHER,
    round(avg(Temp),2) as avg_Temp,
    round(avg(PRESSURE),2) as Avg_Pressure,
    round(avg(HUMIDITY),2) as Avg_Humididty,
    round(avg(CLOUDS),2) as Avg_Clouds
    from Daily_Weather
    Group by Daily_Weather,WEATHER
    Qualify row_number() OVER (PARTITION BY Daily_Weather ORDER BY count(WEATHER) desc)  = 1
)

SELECT *
FROM Daily_Weather_Aggr
Order by Daily_Weather