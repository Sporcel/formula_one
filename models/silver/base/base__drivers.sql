WITH source AS (

    SELECT *

    FROM {{ source('kaggle_f1', 'drivers') }}

),

driver_name_corrections AS (

    SELECT
        CAST(ID_DRIVER AS NUMBER) AS ID_DRIVER,
        FORENAME AS CORRECT_FORENAME,
        SURNAME AS CORRECT_SURNAME

    FROM {{ ref('driver_name_corrections') }}

),

cleaned AS (

    SELECT
        s.DRIVERID AS ID_DRIVER,
        s.DRIVERREF AS REF_DRIVER,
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
        s.LOAD_TIMESTAMP

    FROM source s

    LEFT JOIN driver_name_corrections c
        ON CAST(s.DRIVERID AS NUMBER) = c.ID_DRIVER

),

renamed AS (

    SELECT
        ID_DRIVER,
        REF_DRIVER,
        NUMBER,

        {{ generate_driver_code('SURNAME') }} AS CODE,

        FORENAME,
        SURNAME,
        DOB,
        NATIONALITY,
        LOAD_TIMESTAMP

    FROM cleaned

)

SELECT * FROM renamed