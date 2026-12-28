
with BIKE AS(

    Select *

    FROM {{ source('Demo', 'bike') }}
)

Select *
FROM BIKE