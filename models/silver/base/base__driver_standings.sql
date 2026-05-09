WITH source AS (

    SELECT *

    FROM {{ source('kaggle_f1', 'driver_standings') }}

),

renamed AS (

    SELECT
        DRIVERSTANDINGSID AS DRIVER_STANDINGS_ID,
        RACEID AS RACE_ID,
        DRIVERID AS DRIVER_ID,
        POINTS,
        POSITION,
        POSITIONTEXT AS POSITION_TEXT,
        WINS,
        LOAD_TIMESTAMP

    FROM source

)

SELECT * FROM renamed