{{ config(materialized='table') }}

WITH races AS (

    SELECT *
    FROM {{ ref('stg__races') }}

),

final AS (

    SELECT
        id_race,
        id_circuit,
        NAME AS RACE_NAME,
        ROUND,
        TRY_TO_DATE(DATE) AS DATE_DAY,
        TIME,
        LOAD_TIMESTAMP

    FROM races

)

SELECT * FROM final