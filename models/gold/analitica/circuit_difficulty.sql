{{ config(
    materialized='table'
) }}

WITH circuits AS (

    SELECT *
    FROM {{ ref('dim_circuits') }}
    WHERE LOAD_TIMESTAMP <= '2026-05-05T13:17:28.705'

),

races AS (

    SELECT *
    FROM {{ ref('dim_races') }}
    WHERE LOAD_TIMESTAMP <= '2026-05-05T13:17:28.705'

),

results AS (

    SELECT *
    FROM {{ ref('fct_results') }}
    WHERE LOAD_TIMESTAMP <= '2026-05-05T13:17:28.705'

),

velocidad_media_circuito AS (

    SELECT
        ra.ID_CIRCUIT,
        ROUND(AVG(rs.NUM_FASTEST_LAP_SPEED), 3) AS AVG_SPEED,
        ROUND(MAX(rs.NUM_FASTEST_LAP_SPEED), 3) AS MAX_SPEED

    FROM results rs

    LEFT JOIN races ra
        ON rs.ID_RACE = ra.ID_RACE

    WHERE rs.NUM_FASTEST_LAP_SPEED IS NOT NULL

    GROUP BY
        ra.ID_CIRCUIT

),

porcentaje_abandono_circuito AS (

    SELECT
        ra.ID_CIRCUIT,

        SUM(
            CASE
                WHEN rs.DESC_POSITION_TEXT = 'R' THEN 1
                ELSE 0
            END
        ) AS NUMERO_ABANDONOS,

        COUNT(*) AS NUMERO_DE_CORREDORES,

        ROUND(
            SUM(
                CASE
                    WHEN rs.DESC_POSITION_TEXT = 'R' THEN 1
                    ELSE 0
                END
            ) / NULLIF(COUNT(*), 0) * 100,
            2
        ) AS PORCENTAJE_ABANDONOS

    FROM results rs

    LEFT JOIN races ra
        ON rs.ID_RACE = ra.ID_RACE

    GROUP BY
        ra.ID_CIRCUIT

),

carreras_circuito AS (

    SELECT
        ID_CIRCUIT,
        COUNT(DISTINCT ID_RACE) AS TOTAL_CARRERAS,
        MIN(DATE_DAY) AS PRIMERA_CARRERA,
        MAX(DATE_DAY) AS ULTIMA_CARRERA,
        MIN(EXTRACT(YEAR FROM DATE_DAY)) AS PRIMERA_TEMPORADA,
        MAX(EXTRACT(YEAR FROM DATE_DAY)) AS ULTIMA_TEMPORADA

    FROM races

    GROUP BY
        ID_CIRCUIT

),

final AS (

    SELECT
        c.ID_CIRCUIT,
        c.REF_CIRCUIT,
        c.CIRCUIT_NAME,
        c.LOCATION,
        c.COUNTRY,
        c.LATITUDE,
        c.LONGITUDE,

        COALESCE(cc.TOTAL_CARRERAS, 0) AS TOTAL_CARRERAS,
        cc.PRIMERA_CARRERA,
        cc.ULTIMA_CARRERA,
        cc.PRIMERA_TEMPORADA,
        cc.ULTIMA_TEMPORADA,

        COALESCE(pa.NUMERO_ABANDONOS, 0) AS NUMERO_ABANDONOS,
        COALESCE(pa.NUMERO_DE_CORREDORES, 0) AS NUMERO_DE_CORREDORES,
        COALESCE(pa.PORCENTAJE_ABANDONOS, 0) AS PORCENTAJE_ABANDONOS,

        vmc.AVG_SPEED AS VELOCIDAD_MEDIA_CIRCUITO,
        vmc.MAX_SPEED AS VELOCIDAD_MAXIMA_CIRCUITO,

        CASE
            WHEN COALESCE(pa.PORCENTAJE_ABANDONOS, 0) >= 30 THEN 'Muy difícil'
            WHEN COALESCE(pa.PORCENTAJE_ABANDONOS, 0) >= 20 THEN 'Difícil'
            WHEN COALESCE(pa.PORCENTAJE_ABANDONOS, 0) >= 10 THEN 'Media dificultad'
            ELSE 'Baja dificultad'
        END AS CATEGORIA_DIFICULTAD

    FROM circuits c

    LEFT JOIN porcentaje_abandono_circuito pa
        ON c.ID_CIRCUIT = pa.ID_CIRCUIT

    LEFT JOIN velocidad_media_circuito vmc
        ON c.ID_CIRCUIT = vmc.ID_CIRCUIT

    LEFT JOIN carreras_circuito cc
        ON c.ID_CIRCUIT = cc.ID_CIRCUIT

)

SELECT *
FROM final
ORDER BY
    PORCENTAJE_ABANDONOS DESC,
    NUMERO_ABANDONOS DESC,
    TOTAL_CARRERAS DESC