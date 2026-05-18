WITH pitstops AS (

    SELECT *
    FROM {{ ref('stg__pitstops') }}

),

final AS (

    SELECT
        id_race AS ID_RACE,
        ID_DRIVER,

        STOP AS NUM_STOP,
        LAP AS NUM_LAP,
        TIME AS NAME_TIME,
        DURATION AS NAME_DURATION,
        MILLISECONDS AS NUM_MILLISECONDS,

        LOAD_TIMESTAMP

    FROM pitstops

)

SELECT * FROM final