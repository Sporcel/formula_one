WITH source AS (

    SELECT *

    FROM {{ source('kaggle_f1', 'results') }}

),

renamed AS (

    SELECT
        RESULTID AS ID_RESULT,
        RACEID AS id_race,
        DRIVERID AS ID_DRIVER,
        CONSTRUCTORID AS ID_CONSTRUCTOR,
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
        STATUSID AS ID_STATUS,
        LOAD_TIMESTAMP

    FROM source

)

SELECT * FROM renamed