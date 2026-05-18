WITH source AS (

    SELECT *

    FROM {{ source('kaggle_f1', 'driver_standings') }}

),

renamed AS (

    SELECT
        DRIVERSTANDINGSID AS DRIVER_STANDINGS_ID,
        RACEID AS id_race,
        DRIVERID AS ID_DRIVER,
        POINTS,
        POSITION,
        POSITIONTEXT AS POSITION_TEXT,
        WINS,
        LOAD_TIMESTAMP

    FROM source

)

SELECT * FROM renamed