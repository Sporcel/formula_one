WITH source AS (

    SELECT *

    FROM {{ source('kaggle_f1', 'seasons') }}

)


SELECT * FROM SOURCE