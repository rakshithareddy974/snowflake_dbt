{% macro get_SEASON(x) %}

case when month(To_Timestamp({{x}})) in (12,1,2)
    then 'winter'
    when month(To_Timestamp({{x}})) in (3,4,5)
    then 'spring'
    when month(To_Timestamp({{x}})) in (6,7,8)
    then 'autumn'
    end

{% endmacro%}

{% macro DAY_TYPE(x) %}

case when DAYNAME(To_Timestamp({{x}})) in ('SAT','SUN')
    then 'WEEKEND'
    ELSE 'BUSINESSDAY'
    END

{% endmacro%}