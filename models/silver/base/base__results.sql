WITH source AS (

    SELECT *

    FROM {{ source('kaggle_f1', 'results') }}

),

renamed AS (

    SELECT
        RESULTID AS RESULT_ID,
        RACEID AS RACE_ID,
        DRIVERID AS DRIVER_ID,
        CONSTRUCTORID AS CONSTRUCTOR_ID,
        NUMBER,
        GRID,
        POSITION,
        POSITIONTEXT AS POSITION_TEXT,
        POSITIONORDER AS POSITION_ORDER,
        POINTS,
        LAPS,
        TIME,
        MILLISECONDS,
        FASTESTLAP AS FASTEST_LAP,
        RANK,
        FASTESTLAPTIME AS FASTEST_LAP_TIME,
        FASTESTLAPSPEED AS FASTEST_LAP_SPEED,
        STATUSID AS STATUS_ID,
        LOAD_TIMESTAMP

    FROM source

)

SELECT * FROM renamed