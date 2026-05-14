{{ config(materialized='table') }}

WITH races AS (

    SELECT DISTINCT
        TRY_TO_DATE(DATE) AS DATE_DAY
    FROM {{ ref('base__races') }}
    WHERE DATE IS NOT NULL

),

final AS (

    SELECT
        DATE_DAY,

        YEAR(DATE_DAY) AS YEAR,
        MONTH(DATE_DAY) AS MONTH,
        DAY(DATE_DAY) AS DAY,

        QUARTER(DATE_DAY) AS QUARTER,
        WEEKOFYEAR(DATE_DAY) AS WEEK_OF_YEAR,
        DAYOFWEEK(DATE_DAY) AS DAY_OF_WEEK,

        DAYNAME(DATE_DAY) AS DAY_NAME,
        MONTHNAME(DATE_DAY) AS MONTH_NAME,

        CASE
            WHEN DAYOFWEEK(DATE_DAY) IN (0, 6) THEN TRUE
            ELSE FALSE
        END AS IS_WEEKEND,

        DATE_TRUNC('MONTH', DATE_DAY) AS MONTH_START_DATE,
        DATE_TRUNC('YEAR', DATE_DAY) AS YEAR_START_DATE

    FROM races

)

SELECT * FROM final