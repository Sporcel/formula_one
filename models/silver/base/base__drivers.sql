WITH source AS (

    SELECT *
    FROM {{ source('kaggle_f1', 'drivers') }}

),

renamed AS (

    SELECT
        DRIVERID AS ID_DRIVER,
        DRIVERREF AS REF_DRIVER,
        NUMBER,
        CODE,
        FORENAME,
        SURNAME,
        DOB,
        NATIONALITY,
        URL,
        LOAD_TIMESTAMP

    FROM source

)

SELECT * FROM renamed