WITH source AS (

    SELECT *

    FROM {{ source('kaggle_f1', 'constructors') }}

),

renamed AS (

    SELECT
        CONSTRUCTORID AS ID_CONSTRUCTOR,
        CONSTRUCTORREF AS REF_CONSTRUCTOR,
        NAME,
        NATIONALITY,
        LOAD_TIMESTAMP
    
    FROM source

)

SELECT * FROM renamed


