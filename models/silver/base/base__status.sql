WITH source AS (

    SELECT *

    FROM {{ source('kaggle_f1', 'status') }}

),

renamed AS (

    SELECT
        STATUSID AS ID_STATUS,
        STATUS,
        LOAD_TIMESTAMP
        
        
    FROM source

)

SELECT * FROM renamed