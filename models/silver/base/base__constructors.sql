WITH source AS (

    SELECT *

    FROM {{ source('kaggle_f1', 'constructors') }}

),

renamed AS (

    SELECT
        CONSTRUCTORID AS CONSTRUCTOR_ID,
        CONSTRUCTORREF AS CONSTRUCTOR_REF,
        NAME,
        NATIONALITY,
        URL,
        LOAD_TIMESTAMP
    
    FROM source

)

SELECT * FROM renamed


