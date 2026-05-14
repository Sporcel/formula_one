WITH source AS (

    SELECT *

    FROM {{ source('kaggle_f1', 'constructor_standings') }}

),

renamed AS (

    SELECT
        CONSTRUCTORSTANDINGSID AS ID_CONSTRUCTOR_STANDINGS,
        RACEID AS id_race,
        CONSTRUCTORID AS ID_CONSTRUCTOR,
        POINTS,
        POSITION,
        POSITIONTEXT AS POSITION_TEXT,
        WINS,
        LOAD_TIMESTAMP

    FROM source

)

SELECT * FROM renamed