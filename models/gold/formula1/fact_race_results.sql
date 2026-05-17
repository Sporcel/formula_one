WITH results AS (

    SELECT *
    FROM {{ ref('stg__results') }}

),

races AS (

    SELECT *
    FROM {{ ref('stg__races') }}

),

final AS (

    SELECT
        r.ID_RESULT,
        r.id_race AS ID_RACE,
        r.ID_DRIVER,
        r.ID_CONSTRUCTOR,
        r.ID_STATUS,

        ra.id_circuit AS ID_CIRCUIT,
        ra.DATE AS DATE_DAY,

        r.NUMBER AS NUM_DRIVER_NUMBER,
        r.GRID AS NUM_GRID,
        r.POSITION AS NUM_POSITION,
        r.POSITION_ORDER AS NUM_POSITION_ORDER,
        r.POINTS AS NUM_POINTS,
        r.LAPS AS NUM_LAPS,
        r.MILLISECONDS AS NUM_MILLISECONDS,

        r.FASTEST_LAP AS NUM_FASTEST_LAP,
        r.RANK AS NUM_RANK,
        r.FASTEST_LAP_SPEED AS NUM_FASTEST_LAP_SPEED,

        r.POSITION_TEXT AS POSITION_TEXT,
        r.TIME AS NAME_TIME,
        r.FASTEST_LAP_TIME AS NAME_FASTEST_LAP_TIME,
    
        r.LOAD_TIMESTAMP

    FROM results r

    LEFT JOIN races ra
        ON r.id_race = ra.id_race

    WHERE r.POSITION_ORDER IS NOT NULL

)

SELECT * FROM final