WITH results AS (

    SELECT *
    FROM {{ ref('fct_results') }}
    WHERE LOAD_TIMESTAMP <= '2026-05-05T13:17:28.705'
),

drivers AS (

    SELECT *
    FROM {{ ref('dim_drivers') }}
    WHERE LOAD_TIMESTAMP <= '2026-05-05T13:17:28.705'

),

races AS (

    SELECT *
    FROM {{ ref('dim_races') }}
    WHERE LOAD_TIMESTAMP <= '2026-05-05T13:17:28.705'

),

date_dim AS (

    SELECT *
    FROM {{ ref('dim_date') }}

),

INTERMEDIA AS (
    SELECT

        d.FORENAME || ' ' || d.SURNAME AS NAME_DRIVER,
        dd.YEAR_NUMBER AS NUM_YEAR,
        COUNT(*) AS NUM_VICTORIAS

    FROM results r

    LEFT JOIN drivers d
        ON r.ID_DRIVER = d.ID_DRIVER

    LEFT JOIN races ra
        ON r.ID_RACE = ra.ID_RACE

    LEFT JOIN date_dim dd
        ON ra.DATE_DAY = dd.DATE_DAY

    WHERE r.NUM_POSITION_ORDER = 1

    GROUP BY
       1,2

),

TOP_10 AS (

    SELECT

        NAME_DRIVER,
        SUM(NUM_VICTORIAS) AS TOTAL

    FROM INTERMEDIA
    GROUP BY 1
    QUALIFY ROW_NUMBER() OVER (PARTITION BY NAME_DRIVER ORDER BY TOTAL DESC) < 10
)

SELECT
    INTE.NAME_DRIVER,
    INTE.NUM_YEAR,
    INTE.NUM_VICTORIAS
FROM INTERMEDIA INTE
JOIN TOP_10 T10
    ON INTE.NAME_DRIVER = T10.NAME_DRIVER