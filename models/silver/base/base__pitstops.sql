WITH source AS (

    SELECT *

    FROM {{ source('kaggle_f1', 'pitstops') }}

),

renamed AS (

    SELECT
        RACEID AS RACE_ID,
        DRIVERID AS DRIVER_ID,
        STOP,
        LAP,
        TIME,
        DURATION,
        MILLISECONDS,
        LOAD_TIMESTAMP

    FROM source

)

SELECT * FROM renamed