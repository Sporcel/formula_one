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
        URL,
        LOAD_TIMESTAMP

    FROM source

)

SELECT * FROM renamed