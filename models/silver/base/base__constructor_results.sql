WITH source AS (

    SELECT *

    FROM {{ source('kaggle_f1', 'constructor_results') }}

),

renamed AS (

    SELECT
        CONSTRUCTORRESULTSID AS CONSTRUCTOR_RESULTS_ID,
        RACEID AS RACE_ID,
        CONSTRUCTORID AS CONSTRUCTOR_ID,
        POINTS AS POINTS,
        STATUS AS STATUS,
        LOAD_TIMESTAMP AS LOAD_TIMESTAMP
    
    FROM source

)

SELECT * FROM renamed