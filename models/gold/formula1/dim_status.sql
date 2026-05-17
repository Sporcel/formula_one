{{ config(materialized='table') }}

WITH status AS (

    SELECT *
    FROM {{ ref('stg__status') }}

),

final AS (

    SELECT
        ID_STATUS,
        STATUS,
        LOAD_TIMESTAMP

    FROM status

)

SELECT * FROM final