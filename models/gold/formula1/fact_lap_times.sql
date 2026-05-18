{{ config(
    materialized='incremental',
    incremental_strategy='append'
) }}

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

        lt.LAP AS NUM_LAP,
        lt.POSITION AS NUM_POSITION,
        lt.TIME,
        lt.MILLISECONDS AS NUM_MILLISECONDS,

        lt.LOAD_TIMESTAMP

    FROM lap_times lt

    LEFT JOIN races r
        ON lt.id_race = r.id_race

    WHERE lt.MILLISECONDS IS NOT NULL

)

SELECT * FROM final

{% if is_incremental() %}
    WHERE LOAD_TIMESTAMP > (SELECT MAX(LOAD_TIMESTAMP) FROM {{ this }})
{% endif %}