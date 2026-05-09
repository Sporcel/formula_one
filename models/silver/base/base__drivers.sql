WITH source AS (

    SELECT *

    FROM {{ source('kaggle_f1', 'drivers') }}

),

renamed AS (

    SELECT
        DRIVERID AS DRIVER_ID,
        DRIVERREF AS DRIVER_REF,
        NUMBER,
        CODE,

        {{ clean_text('FORENAME') }} AS FORENAME,
        {{ clean_text('SURNAME') }} AS SURNAME,

        DOB,
        NATIONALITY,
        URL,
        LOAD_TIMESTAMP

    FROM source

)

SELECT * FROM renamed