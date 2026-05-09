WITH source AS (

    SELECT *

    FROM {{ source('kaggle_f1', 'constructor_standings') }}

),

renamed AS (

    SELECT
        CONSTRUCTORSTANDINGSID AS CONSTRUCTOR_STANDINGS_ID,
        RACEID AS RACE_ID,
        CONSTRUCTORID AS CONSTRUCTOR_ID,
        POINTS,
        POSITION,
        POSITIONTEXT AS POSITION_TEXT,
        WINS,
        LOAD_TIMESTAMP

    FROM source

)

SELECT * FROM renamed