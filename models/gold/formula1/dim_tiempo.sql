{{ config(materialized='table') }}

WITH dates AS (

    SELECT DISTINCT
        DATE_DAY
    FROM {{ ref('fact_race_results') }}
    WHERE DATE_DAY IS NOT NULL

),

final AS (

    SELECT
        DATE_DAY,
        YEAR(DATE_DAY) AS YEAR,
        MONTH(DATE_DAY) AS MONTH,
        DAY(DATE_DAY) AS DAY

    FROM dates

)

SELECT * FROM final