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

        -- TIME viene como VARCHAR en bronze.
        -- Convertimos valores tipo '\N', '', 'NULL', etc. a NULL
        -- y después lo casteamos a TIME.
        TRY_TO_TIME({{ clean_nulls('TIME') }}) AS TIME,

        {{ clean_nulls('URL') }} AS URL,
        LOAD_TIMESTAMP

    FROM source

)

SELECT * FROM renamed