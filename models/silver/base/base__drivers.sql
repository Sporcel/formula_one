WITH source AS (

    SELECT *

    FROM {{ source('kaggle_f1', 'drivers') }}

),

driver_name_corrections AS (

    SELECT
        CAST(DRIVER_ID AS NUMBER) AS DRIVER_ID,
        FORENAME AS CORRECT_FORENAME,
        SURNAME AS CORRECT_SURNAME

    FROM {{ ref('driver_name_corrections') }}

),

cleaned AS (

    SELECT
        s.DRIVERID AS DRIVER_ID,
        s.DRIVERREF AS DRIVER_REF,
        s.NUMBER,

        COALESCE(
            c.CORRECT_FORENAME,
            {{ clean_text('s.FORENAME') }}
        ) AS FORENAME,

        COALESCE(
            c.CORRECT_SURNAME,
            {{ clean_text('s.SURNAME') }}
        ) AS SURNAME,

        s.DOB,
        s.NATIONALITY,
        s.URL,
        s.LOAD_TIMESTAMP

    FROM source s

    LEFT JOIN driver_name_corrections c
        ON CAST(s.DRIVERID AS NUMBER) = c.DRIVER_ID

),

renamed AS (

    SELECT
        DRIVER_ID,
        DRIVER_REF,
        NUMBER,

        {{ generate_driver_code('SURNAME') }} AS CODE,

        FORENAME,
        SURNAME,
        DOB,
        NATIONALITY,
        URL,
        LOAD_TIMESTAMP

    FROM cleaned

)

SELECT * FROM renamed