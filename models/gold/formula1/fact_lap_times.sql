{{ config(materialized='table') }}

WITH lap_times AS (

    SELECT *
    FROM {{ ref('stg__lap_times') }}

),

races AS (

    SELECT *
    FROM {{ ref('stg__races') }}

),

final AS (

    SELECT
        lt.id_race,
        lt.ID_DRIVER,

        TRY_TO_DATE(r.DATE) AS DATE_DAY,
        r.id_circuit,

        lt.LAP,
        lt.POSITION,
        lt.TIME,
        lt.MILLISECONDS,

        CASE
            WHEN lt.MILLISECONDS = MIN(lt.MILLISECONDS) OVER (PARTITION BY lt.id_race)
                THEN TRUE
            ELSE FALSE
        END AS IS_FASTEST_LAP_IN_RACE,

        lt.LOAD_TIMESTAMP

    FROM lap_times lt

    LEFT JOIN races r
        ON lt.id_race = r.id_race

    WHERE lt.MILLISECONDS IS NOT NULL

)

SELECT * FROM final