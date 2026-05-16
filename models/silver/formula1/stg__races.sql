WITH source AS (

    SELECT *

    FROM {{ source('kaggle_f1', 'races') }}

),

renamed AS (

    SELECT
        RACEID AS ID_RACE,
        ROUND,
        CIRCUITID AS ID_CIRCUIT,
        NAME,
        DATE,

        COALESCE(
            {{ clean_nulls('TIME') }},
            'No disponible'
        ) AS TIME,

        LOAD_TIMESTAMP

    FROM source

)

SELECT * FROM renamed