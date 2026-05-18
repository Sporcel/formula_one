{{ config(materialized='table') }}

WITH constructor_standings AS (

    SELECT *
    FROM {{ ref('stg__constructors_standings') }}

),

final AS (

    SELECT
        ID_CONSTRUCTOR_STANDINGS,
        id_race,
        ID_CONSTRUCTOR,

        POINTS AS NUM_POINTS,
        POSITION,
        WINS,

        LOAD_TIMESTAMP

    FROM constructor_standings

)

SELECT * FROM final