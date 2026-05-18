WITH circuits AS (

    SELECT *
    FROM {{ ref('base__circuits') }}

),

altitude AS (

    SELECT *
    FROM {{ ref('base__altitude') }}

),

cleaned AS (

    SELECT
        c.id_circuit,
        c.ref_circuit,

        {{ clean_text('c.name') }} AS name,
        {{ clean_text('c.location') }} AS location,
        {{ clean_text('c.country') }} AS country,

        c.latitude,
        c.longitude,

        COALESCE(
            c.altitude,
            a.altitude
        ) AS altitude,

        c.load_timestamp

    FROM circuits c

    LEFT JOIN altitude a
        ON c.id_circuit = a.id_circuit

)

SELECT * FROM cleaned