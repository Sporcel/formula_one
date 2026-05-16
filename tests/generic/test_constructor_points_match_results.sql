{% test constructor_points_match_results(model, results_model, races_model, min_year=2018) %}

WITH constructor_results AS (

    SELECT
        cr.ID_CONSTRUCTOR_RESULTS,
        cr.id_race,
        cr.ID_CONSTRUCTOR,
        cr.POINTS AS CONSTRUCTOR_POINTS,
        YEAR(TRY_TO_DATE(ra.DATE)) AS RACE_YEAR

    FROM {{ model }} cr

    LEFT JOIN {{ races_model }} ra
        ON cr.id_race = ra.id_race

),

driver_results AS (

    SELECT
        id_race,
        ID_CONSTRUCTOR,
        SUM(POINTS) AS DRIVER_POINTS_SUM

    FROM {{ results_model }}

    GROUP BY
        id_race,
        ID_CONSTRUCTOR

),

comparison AS (

    SELECT
        cr.ID_CONSTRUCTOR_RESULTS,
        cr.id_race,
        cr.RACE_YEAR,
        cr.ID_CONSTRUCTOR,
        cr.CONSTRUCTOR_POINTS,
        dr.DRIVER_POINTS_SUM,
        cr.CONSTRUCTOR_POINTS - dr.DRIVER_POINTS_SUM AS POINTS_DIFFERENCE

    FROM constructor_results cr

    LEFT JOIN driver_results dr
        ON cr.id_race = dr.id_race
        AND cr.ID_CONSTRUCTOR = dr.ID_CONSTRUCTOR

    WHERE cr.RACE_YEAR >= {{ min_year }}

)

SELECT *
FROM comparison
WHERE DRIVER_POINTS_SUM IS NULL
   OR ABS(CONSTRUCTOR_POINTS - DRIVER_POINTS_SUM) > 0.001

{% endtest %}