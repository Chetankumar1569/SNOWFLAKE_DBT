With CTE AS(
    Select t.*,w.*
    from {{ ref('Trip_Fact') }} t
    left join {{ ref('Daily_Weather') }} w
    on  t.TRIP_DATE = w.DAILY_WEATHER 

    Order by TRIP_DATE desc
)

Select *
from CTE