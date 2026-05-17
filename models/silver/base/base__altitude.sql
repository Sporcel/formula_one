WITH source AS (

    SELECT *
    FROM {{ ref('circuits_altitude') }}

),

renamed AS (

    SELECT
        CIRCUITID AS id_circuit,
        ALT AS altitude

    FROM source

)

SELECT * FROM renamed