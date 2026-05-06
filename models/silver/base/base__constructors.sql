WITH source AS (

    SELECT *

    FROM {{ source('kaggle_f1', 'constructors') }}

),

renamed AS (

    SELECT
        CONSTRUCTORID AS CONSTRUCTOR_ID,
        CONSTRUCTORREF AS CONSTRUCTOR_REF,
        NAME AS NAME,
        NATIONALITY AS NATIONALITY,
        URL AS URL,
        LOAD_TIMESTAMP AS LOAD_TIMESTAMP
    
    FROM source

)

SELECT * FROM renamed


