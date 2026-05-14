{{ config(materialized='table') }}

WITH results AS (

    SELECT *
    FROM {{ ref('base__results') }}

),

races AS (

    SELECT *
    FROM {{ ref('base__races') }}

),

drivers AS (

    SELECT *
    FROM {{ ref('base__drivers') }}

),

final AS (

    SELECT
        r.ID_RESULT,
        r.ID_RACE,
        r.ID_DRIVER,

        d.FORENAME || ' ' || d.SURNAME AS DRIVER_FULL_NAME,

        r.ID_CONSTRUCTOR,
        r.ID_STATUS,

        TRY_TO_DATE(ra.DATE) AS DATE_DAY,
        ra.ID_CIRCUIT,

        r.GRID,
        TRY_TO_NUMBER(r.POSITION_ORDER) AS POSITION_ORDER,

        r.POINTS,
        r.LAPS,
        r.MILLISECONDS,

        r.FASTEST_LAP,
        r.RANK,
        r.FASTEST_LAP_TIME,
        r.FASTEST_LAP_SPEED,

        CASE
            WHEN TRY_TO_NUMBER(r.POSITION_ORDER) = 1 THEN TRUE
            ELSE FALSE
        END AS IS_WINNER,

        CASE
            WHEN TRY_TO_NUMBER(r.POSITION_ORDER) <= 3 THEN TRUE
            ELSE FALSE
        END AS IS_PODIUM,

        CASE
            WHEN r.POINTS > 0 THEN TRUE
            ELSE FALSE
        END AS IS_POINTS_FINISH,

        r.LOAD_TIMESTAMP

    FROM results r

    LEFT JOIN races ra
        ON r.ID_RACE = ra.ID_RACE

    LEFT JOIN drivers d
        ON r.ID_DRIVER = d.ID_DRIVER

    WHERE r.POSITION_ORDER IS NOT NULL

)

SELECT * FROM final