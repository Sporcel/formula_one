WITH results AS (

    SELECT *
    FROM {{ ref('base__results') }}

),

status AS (

    SELECT *
    FROM {{ ref('stg__status') }}

),

final AS (

    SELECT
        r.ID_RESULT,
        r.id_race,
        r.ID_DRIVER,
        r.ID_CONSTRUCTOR,

        s.ID_STATUS,
        r.STATUS,

        r.NUMBER,
        r.GRID,
        r.POSITION,
        r.POSITION_TEXT,
        r.POSITION_ORDER,
        r.POINTS,
        r.LAPS,
        r.TIME,
        r.MILLISECONDS,
        r.FASTEST_LAP,
        r.RANK,
        r.FASTEST_LAP_TIME,
        r.FASTEST_LAP_SPEED,
        r.LOAD_TIMESTAMP

    FROM results r

    LEFT JOIN status s
        ON UPPER(TRIM(r.STATUS)) = UPPER(TRIM(s.STATUS))

)

SELECT * FROM final