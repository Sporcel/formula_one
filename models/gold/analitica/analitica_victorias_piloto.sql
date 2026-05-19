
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

victorias AS (

    SELECT
        r.ID_DRIVER,
        d.FORENAME || ' ' || d.SURNAME AS NAME_DRIVER,

        r.ID_RACE,
        ra.DATE_DAY,

        dd.YEAR_NUMBER AS NUM_YEAR,
        dd.MONTH_OF_YEAR AS NUM_MONTH,
        dd.MONTH_NAME AS NAME_MONTH,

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
        r.ID_DRIVER,
        d.FORENAME,
        d.SURNAME,
        r.ID_RACE,
        ra.DATE_DAY,
        dd.YEAR_NUMBER,
        dd.MONTH_OF_YEAR,
        dd.MONTH_NAME

)

SELECT *
FROM victorias