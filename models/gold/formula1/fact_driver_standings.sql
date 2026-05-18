WITH driver_standings AS (

    SELECT *
    FROM {{ ref('stg__driver_standings') }}

),

final AS (

    SELECT
        DRIVER_STANDINGS_ID AS ID_DRIVER_STANDINGS,
        id_race AS ID_RACE,
        ID_DRIVER,

        POINTS AS NUM_POINTS,
        POSITION AS NUM_POSITION,
        POSITION_TEXT,
        WINS AS NUM_WINS,

        LOAD_TIMESTAMP

    FROM driver_standings

)

SELECT * FROM final