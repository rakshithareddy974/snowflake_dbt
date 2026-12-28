with CTE AS(

    Select
    
    To_Timestamp(started_at) as started_at,
    date(To_Timestamp(started_at)) AS date_started_at,
    hour(To_Timestamp(started_at)) AS hour_started_at,

    {{ DAY_TYPE('started_at')}} AS DAY_TYPE,

    {{ get_SEASON('started_at')}} AS STATION_OF_YEAR

    from {{ source('Demo', 'bike') }}
    where started_at != 'started_at'
)

Select
*
from CTE