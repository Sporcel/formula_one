WITH source AS (

    SELECT *

    
    FROM {{ source('kaggle_f1', 'constructor_results') }}

),

renamed AS (

    SELECT
        CONSTRUCTORRESULTSID AS ID_CONSTRUCTOR_RESULTS,
        RACEID AS id_race,
        CONSTRUCTORID AS ID_CONSTRUCTOR,
        POINTS,
        LOAD_TIMESTAMP
    
    FROM source

)

SELECT * FROM renamed