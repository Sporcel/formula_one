WITH source AS (

    SELECT *
    FROM {{ ref('drivers_snapshot') }}

),

renamed AS (

    SELECT
        DRIVERID AS ID_DRIVER,
        DRIVERREF AS REF_DRIVER,
        NUMBER,
        CODE,
        FORENAME,
        SURNAME,
        TRY_TO_DATE(DOB) AS DOB,
        NATIONALITY,
        URL,
        COUNTRY_OF_RESIDENCE,
        LOAD_TIMESTAMP

    FROM source 
    WHERE DBT_VALID_TO IS NULL

)

SELECT * FROM renamed