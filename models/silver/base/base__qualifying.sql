WITH source AS (

    SELECT *

    FROM {{ source('kaggle_f1', 'qualifying') }}

),

renamed AS (

    SELECT
        QUALIFYID AS QUALIFY_ID,
        RACEID AS RACE_ID,
        DRIVERID AS DRIVER_ID,
        CONSTRUCTORID AS CONSTRUCTOR_ID,
        NUMBER AS NUMBER,
        POSITION AS POSITION,

        {{ clean_nulls('Q1') }} AS Q1,
        {{ clean_nulls('Q2') }} AS Q2,
        {{ clean_nulls('Q3') }} AS Q3,

        LOAD_TIMESTAMP AS LOAD_TIMESTAMP
    
    FROM source

)

SELECT * FROM renamed