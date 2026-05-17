{{ config(materialized='table') }}

WITH qualifying AS (

    SELECT *
    FROM {{ ref('stg__qualifying') }}

),

races AS (

    SELECT *
    FROM {{ ref('stg__races') }}

),

final AS (

    SELECT
        q.ID_QUALIFY,
        q.id_race,
        q.ID_DRIVER,
        q.ID_CONSTRUCTOR,

        TRY_TO_DATE(r.DATE) AS DATE_DAY,
        r.id_circuit,

        q.POSITION,

        q.Q1,
        q.Q2,
        q.Q3,

        /* Tiempos en milisegundos */
        {{ time_to_milliseconds('q.Q1') }} AS Q1_MILLISECONDS,
        {{ time_to_milliseconds('q.Q2') }} AS Q2_MILLISECONDS,
        {{ time_to_milliseconds('q.Q3') }} AS Q3_MILLISECONDS,

        LEAST(
            COALESCE({{ time_to_milliseconds('q.Q1') }}, 999999999),
            COALESCE({{ time_to_milliseconds('q.Q2') }}, 999999999),
            COALESCE({{ time_to_milliseconds('q.Q3') }}, 999999999)
        ) AS BEST_QUALIFYING_MILLISECONDS,

        q.LOAD_TIMESTAMP

    FROM qualifying q

    LEFT JOIN races r
        ON q.id_race = r.id_race

)

SELECT * FROM final