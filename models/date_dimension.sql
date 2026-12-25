with CTE AS(

    Select
    
    To_Timestamp(started_at) as started_at,
    date(To_Timestamp(started_at)) AS date_started_at,
    hour(To_Timestamp(started_at)) AS hour_started_at,

    case when month(To_Timestamp(started_at)) in (12,1,2)
    then 'winter'
    when month(To_Timestamp(started_at)) in (3,4,5)
    then 'spring'
    when month(To_Timestamp(started_at)) in (6,7,8)
    then 'autumn'
    end as station_of_year

    from {{ source('Demo', 'bike') }}
    where started_at != 'started_at'
)

Select
*
from CTE