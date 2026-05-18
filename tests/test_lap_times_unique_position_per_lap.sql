WITH datos_drivers AS (
    SELECT
        *
    FROM {{ ref('stg__lap_times') }}
    WHERE LOAD_TIMESTAMP <= '2026-05-05'
),

duplicated_driver_position AS (

    SELECT
        id_race,
        LAP,
        ID_DRIVER,
        COUNT(DISTINCT POSITION) AS DISTINCT_POSITIONS,
        COUNT(*) AS TOTAL_ROWS
    FROM datos_drivers

    GROUP BY
        id_race,
        LAP,
        ID_DRIVER
    HAVING COUNT(DISTINCT POSITION) > 1
        OR COUNT(*) > 1

),

duplicated_position_driver AS (

    SELECT
        id_race,
        LAP,
        POSITION,
        COUNT(DISTINCT ID_DRIVER) AS DISTINCT_DRIVERS,
        COUNT(*) AS TOTAL_ROWS
    FROM datos_drivers
    GROUP BY
        id_race,
        LAP,
        POSITION
    HAVING COUNT(DISTINCT ID_DRIVER) > 1
        OR COUNT(*) > 1

),

failures AS (

    SELECT
        'DRIVER_IN_MULTIPLE_POSITIONS' AS FAILURE_TYPE,
        id_race,
        LAP,
        ID_DRIVER,
        NULL AS POSITION,
        DISTINCT_POSITIONS,
        NULL AS DISTINCT_DRIVERS,
        TOTAL_ROWS
    FROM duplicated_driver_position

    UNION ALL

    SELECT
        'POSITION_ASSIGNED_TO_MULTIPLE_DRIVERS' AS FAILURE_TYPE,
        id_race,
        LAP,
        NULL AS ID_DRIVER,
        POSITION,
        NULL AS DISTINCT_POSITIONS,
        DISTINCT_DRIVERS,
        TOTAL_ROWS
    FROM duplicated_position_driver

)

SELECT *
FROM failures