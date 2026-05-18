WITH drivers AS (

    SELECT *
    FROM {{ ref('stg__drivers') }}

),

final AS (

    SELECT
        ID_DRIVER,
        REF_DRIVER,

        FORENAME,
        SURNAME,
        FORENAME || ' ' || SURNAME AS DRIVER_FULL_NAME,

        NUMBER,
        CODE,
        TRY_TO_DATE(DOB) AS DOB,
        NATIONALITY,
        COUNTRY_OF_RESIDENCE,
        LOAD_TIMESTAMP

    FROM drivers

)

SELECT * FROM final