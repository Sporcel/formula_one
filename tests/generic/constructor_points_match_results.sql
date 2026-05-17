{% test constructor_points_match_results(
    model,
    results_model,
    races_model,
    min_year=1950,
    max_year=2025
) %}

WITH constructor_results AS (

    SELECT
        cr.ID_CONSTRUCTOR_RESULTS,
        cr.id_race,
        cr.ID_CONSTRUCTOR,
        CAST(cr.POINTS AS FLOAT) AS CONSTRUCTOR_POINTS,
        YEAR(TRY_TO_DATE(ra.DATE)) AS RACE_YEAR

    FROM {{ model }} cr

    LEFT JOIN {{ races_model }} ra
        ON cr.id_race = ra.id_race

    WHERE YEAR(TRY_TO_DATE(ra.DATE)) BETWEEN {{ min_year }} AND {{ max_year }}

),

driver_results_base AS (

    SELECT
        r.id_race,
        r.ID_CONSTRUCTOR,
        YEAR(TRY_TO_DATE(ra.DATE)) AS RACE_YEAR,
        r.ID_DRIVER,
        CAST(r.POINTS AS FLOAT) AS DRIVER_POINTS

    FROM {{ results_model }} r

    LEFT JOIN {{ races_model }} ra
        ON r.id_race = ra.id_race

    WHERE YEAR(TRY_TO_DATE(ra.DATE)) BETWEEN {{ min_year }} AND {{ max_year }}

),

driver_results_expected AS (

    SELECT
        id_race,
        ID_CONSTRUCTOR,
        RACE_YEAR,

        CASE
            WHEN RACE_YEAR <= 1979 THEN MAX(DRIVER_POINTS)
            ELSE SUM(DRIVER_POINTS)
        END AS EXPECTED_CONSTRUCTOR_POINTS

    FROM driver_results_base

    GROUP BY
        id_race,
        ID_CONSTRUCTOR,
        RACE_YEAR

),

comparison AS (

    SELECT
        cr.ID_CONSTRUCTOR_RESULTS,
        cr.id_race,
        cr.RACE_YEAR,
        cr.ID_CONSTRUCTOR,
        cr.CONSTRUCTOR_POINTS,
        dre.EXPECTED_CONSTRUCTOR_POINTS,
        cr.CONSTRUCTOR_POINTS - dre.EXPECTED_CONSTRUCTOR_POINTS AS POINTS_DIFFERENCE

    FROM constructor_results cr

    LEFT JOIN driver_results_expected dre
        ON cr.id_race = dre.id_race
        AND cr.ID_CONSTRUCTOR = dre.ID_CONSTRUCTOR

)

SELECT *
FROM comparison
WHERE EXPECTED_CONSTRUCTOR_POINTS IS NULL
   OR ABS(CONSTRUCTOR_POINTS - EXPECTED_CONSTRUCTOR_POINTS) > 0.001

{% endtest %}