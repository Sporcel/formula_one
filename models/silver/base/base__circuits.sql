WITH source AS (

    SELECT *
    FROM {{ source('kaggle_f1', 'circuits') }}

),

renamed AS (

    SELECT
        CIRCUITID AS id_circuit,
        CIRCUITREF AS ref_circuit,
        NAME,
        LOCATION,
        COUNTRY,
        LAT AS latitude,
        LNG AS longitude,
        ALT AS altitude,
        LOAD_TIMESTAMP
        
    FROM source

),

altitude_seed AS (

    SELECT
        CIRCUITID AS id_circuit,
        ALT AS seed_altitude
    FROM {{ ref('circuits_altitude') }}

),

cleaned AS (

    SELECT
        r.id_circuit,
        r.ref_circuit,

        {{ clean_text('r.name') }} AS name,
        {{ clean_text('r.location') }} AS location,
        {{ clean_text('r.country') }} AS country,

        r.latitude,
        r.longitude,

        COALESCE(
            r.altitude,
            a.seed_altitude
        ) AS altitude,

        r.load_timestamp

    FROM renamed r

    LEFT JOIN altitude_seed a
        ON r.id_circuit = a.id_circuit

)

SELECT * FROM cleaned