
with BIKE AS(

    Select START_STATIO_ID AS STATION_ID,
    START_STATION_NAME AS STATION_NAME,
    START_LAT AS STATION_LAT,
    START_LNG AS STATION_LNG

    FROM {{ source('Demo', 'bike') }}
    where STARTED_AT != 'STARTED_AT'
)

Select *
FROM BIKE