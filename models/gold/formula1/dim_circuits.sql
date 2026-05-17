
WITH circuits AS (

    SELECT *
    FROM {{ ref('stg__circuits') }}

),

final AS (

    SELECT
        ID_CIRCUIT,
        REF_CIRCUIT,
        NAME AS CIRCUIT_NAME,
        LOCATION,
        COUNTRY,
        LATITUDE,
        LONGITUDE,
        ALTITUDE,
        LOAD_TIMESTAMP

    FROM circuits

)

SELECT * FROM final