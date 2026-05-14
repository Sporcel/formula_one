{{ config(materialized='table') }}

WITH results AS (

    SELECT *
    FROM {{ ref('base__results') }}

),

races AS (

    SELECT *
    FROM {{ ref('base__races') }}

),

final AS (

    SELECT
        r.ID_RESULT,
        r.ID_DRIVER,
        TRY_TO_DATE(ra.DATE) AS DATE_DAY,
        TRY_TO_NUMBER(r.POSITION_ORDER) AS POSITION_ORDER,

        CASE
            WHEN TRY_TO_NUMBER(r.POSITION_ORDER) = 1 THEN TRUE
            ELSE FALSE
        END AS IS_WINNER

    FROM results r

    LEFT JOIN races ra
        ON r.ID_RACE = ra.ID_RACE

    WHERE r.POSITION_ORDER IS NOT NULL

)

SELECT * FROM final