WITH source AS (

    SELECT *

    FROM {{ source('kaggle_f1', 'laptimes') }}

),

renamed AS (

    SELECT
        RACEID AS RACE_ID,
        DRIVERID AS DRIVER_ID,
        LAP,
        POSITION,
        TIME,
        MILLISECONDS,
        LOAD_TIMESTAMP

    FROM source

)

SELECT * FROM renamed