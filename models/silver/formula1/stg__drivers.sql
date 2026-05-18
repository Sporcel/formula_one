WITH drivers AS (

    SELECT *
    FROM {{ ref('base__drivers') }}

),

name_corrections AS (

    SELECT *
    FROM {{ ref('base__driver_name_corrections') }}

),

cleaned AS (

    SELECT
        d.ID_DRIVER,
        d.REF_DRIVER,
        d.NUMBER,

        COALESCE(
            nc.corrected_forename,
            {{ clean_text('d.FORENAME') }}
        ) AS FORENAME,

        COALESCE(
            nc.corrected_surname,
            {{ clean_text('d.SURNAME') }}
        ) AS SURNAME,

        TRY_TO_DATE(d.DOB) AS DOB,
        d.NATIONALITY,
        d.COUNTRY_OF_RESIDENCE,
        d.LOAD_TIMESTAMP

    FROM drivers d

    LEFT JOIN name_corrections nc
        ON d.ID_DRIVER = nc.ID_DRIVER

),

final AS (

    SELECT
        ID_DRIVER,
        REF_DRIVER,
        NUMBER,

        {{ generate_driver_code('SURNAME') }} AS CODE,

        FORENAME,
        SURNAME,
        TRY_TO_DATE(DOB) AS DOB,
        NATIONALITY,
        COUNTRY_OF_RESIDENCE,
        LOAD_TIMESTAMP

    FROM cleaned

)

SELECT * FROM final