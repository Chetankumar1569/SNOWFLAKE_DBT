{% macro get_season(x)%}

CASE WHEN Month(TO_Timestamp({{x}})) in (12,1,2) Then 'WINTER'
         WHEN Month(TO_Timestamp({{x}})) in (3,4,5) Then 'SPRING'
         WHEN Month(TO_Timestamp({{x}})) in (6,7,8) Then 'SUMMER' ELSE 'AUTUMN' END

{% endmacro %}

{% macro day_type(x)%}

CASE WHEN DAYNAME(TO_Timestamp({{x}})) in ('Sat','Sun') Then 'WEEKEND' ELSE 'BUSINESS DAY' END

{% endmacro %}