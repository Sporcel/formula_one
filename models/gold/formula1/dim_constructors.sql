{{ config(materialized='table') }}

WITH constructors AS (

    SELECT *
    FROM {{ ref('stg__constructors') }}

),

final AS (

    SELECT
        ID_CONSTRUCTOR,
        REF_CONSTRUCTOR,
        NAME AS CONSTRUCTOR_NAME,
        NATIONALITY,
        LOAD_TIMESTAMP

    FROM constructors

)

SELECT * FROM final