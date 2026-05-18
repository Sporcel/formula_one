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
        q.id_race AS ID_RACE,
        q.ID_DRIVER,
        q.ID_CONSTRUCTOR,

        ra.id_circuit AS ID_CIRCUIT,
        ra.DATE AS DATE_DAY,

        q.NUMBER AS NUM_DRIVER_NUMBER,
        q.POSITION AS NUM_POSITION,

        q.Q1 AS NUM_Q1,
        q.Q2 AS NUM_Q2,
        q.Q3 AS NUM_Q3,

        q.LOAD_TIMESTAMP

    FROM qualifying q

    LEFT JOIN races ra
        ON q.id_race = ra.id_race

)

SELECT * FROM final