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
        r.ID_RACE,
        r.ID_DRIVER,
        r.ID_CONSTRUCTOR,
        r.ID_STATUS,

        TRY_TO_DATE(ra.DATE) AS DATE_DAY,
        ra.ROUND,
        ra.ID_CIRCUIT,

        r.NUMBER,
        r.GRID,
        r.POSITION,
        r.POSITION_TEXT,

        COALESCE(
            r.POSITION_ORDER,
            TRY_TO_NUMBER(CAST(r.POSITION AS VARCHAR)),
            TRY_TO_NUMBER(CAST(r.POSITION_TEXT AS VARCHAR))
        ) AS POSITION_ORDER,

        r.POINTS,
        r.LAPS,
        r.TIME,
        r.MILLISECONDS,
        r.FASTEST_LAP,
        r.RANK,
        r.FASTEST_LAP_TIME,
        r.FASTEST_LAP_SPEED,

        CASE
            WHEN COALESCE(
                r.POSITION_ORDER,
                TRY_TO_NUMBER(CAST(r.POSITION AS VARCHAR)),
                TRY_TO_NUMBER(CAST(r.POSITION_TEXT AS VARCHAR))
            ) = 1 THEN TRUE
            ELSE FALSE
        END AS IS_WINNER,

        CASE
            WHEN COALESCE(
                r.POSITION_ORDER,
                TRY_TO_NUMBER(CAST(r.POSITION AS VARCHAR)),
                TRY_TO_NUMBER(CAST(r.POSITION_TEXT AS VARCHAR))
            ) <= 3 THEN TRUE
            ELSE FALSE
        END AS IS_PODIUM,

        CASE
            WHEN r.POINTS > 0 THEN TRUE
            ELSE FALSE
        END AS IS_POINTS_FINISH,

        CASE
            WHEN TRY_TO_NUMBER(CAST(r.POSITION_TEXT AS VARCHAR)) IS NOT NULL THEN TRUE
            ELSE FALSE
        END AS IS_CLASSIFIED,

        r.LOAD_TIMESTAMP

    FROM results r

    LEFT JOIN races ra
        ON r.ID_RACE = ra.ID_RACE

)

SELECT * FROM final