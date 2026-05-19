
WITH results AS (

    SELECT *
    FROM {{ ref('fct_results') }}

),

drivers AS (

    SELECT *
    FROM {{ ref('dim_drivers') }}

),

races AS (

    SELECT *
    FROM {{ ref('dim_races') }}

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
       ALL

),

TOP_10 AS (

    SELECT

        NAME_DRIVER,
        SUM(NUM_VICTORIAS) AS TOTAL

    FROM INTERMEDIA
    QUALIIFY ROW_NUMBER() OVER (PARTITION BY NAME_DRIVER ORDER BY TOTAL DESC) < 10
)

SELECT *
FROM victorias
QUALIFY ROW_NUMBER() OVER (PARTITION BY NAME_DRIVER ORDER BY SUM (NUM_VICTORIAS) DESC) < 10