WITH constructor_results AS (

    SELECT *
    FROM {{ ref('stg__constructor_results') }}

),

final AS (

    SELECT
        ID_CONSTRUCTOR_RESULTS,
        id_race,
        ID_CONSTRUCTOR,
        POINTS,
        LOAD_TIMESTAMP

    FROM constructor_results

)

SELECT * FROM final