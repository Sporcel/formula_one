WITH source AS (

    SELECT *
    FROM {{ source('kaggle_f1', 'circuits') }}

),

renamed AS (

    SELECT
        CIRCUITID AS circuit_id,
        CIRCUITREF AS circuit_ref,
        NAME AS name,
        LOCATION AS location,
        COUNTRY AS country,
        LAT AS latitude,
        LNG AS longitude,
        ALT AS altitude,
        URL AS url,
        LOAD_TIMESTAMP AS load_timestamp
        
    FROM source

),

altitude_seed AS (

    SELECT
        circuit_id,
        alt AS seed_altitude
    FROM {{ ref('circuits_altitude') }}

),

cleaned AS (

    SELECT
        r.circuit_id,
        r.circuit_ref,

        {{ clean_text('r.name') }} AS name,
        {{ clean_text('r.location') }} AS location,
        {{ clean_text('r.country') }} AS country,

        r.latitude,
        r.longitude,

        COALESCE(
            r.altitude,
            a.seed_altitude
        ) AS altitude,

        r.url,
        r.load_timestamp

    FROM renamed r
    LEFT JOIN altitude_seed a
        ON r.circuit_id = a.circuit_id

)

SELECT * FROM cleaned