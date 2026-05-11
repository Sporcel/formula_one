WITH source AS (

    SELECT *

    FROM {{ source('kaggle_f1', 'races') }}

),

renamed AS (

    SELECT
        RACEID AS RACE_ID,
        YEAR,
        ROUND,
        CIRCUITID AS CIRCUIT_ID,
        NAME,
        DATE,

        COALESCE(
            {{ clean_nulls('TIME') }},
            'No disponible'
        ) AS TIME,

        URL,
        LOAD_TIMESTAMP

    FROM source

)

SELECT * FROM renamed