with DAILY_WEATHER AS (

    Select DATE(time) AS DAILY_WEATHER, weather, Temp, PRESSURE, HUMIDITY, CLOUDS
    from {{ source('Demo', 'weather') }}
    limit 10
),

DAILY_WEATHER_AGG AS (

    Select DAILY_WEATHER, weather, 
    ROUND(AVG(Temp),2) AS AVG_TEMP,
    ROUND(AVG(PRESSURE),2) AS AVG_PRESSURE,
    ROUND(AVG(HUMIDITY),2) AS HUMIDITY,
    ROUND(AVG(CLOUDS),2) AS CLOUDS

    from DAILY_WEATHER

    group by DAILY_WEATHER, weather
    
    QUALIFY ROW_NUMBER() OVER (PARTITION BY DAILY_WEATHER ORDER BY count(weather) DESC) = 1
)
Select *
from DAILY_WEATHER_AGG