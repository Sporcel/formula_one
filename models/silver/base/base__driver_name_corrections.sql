WITH source AS (

    SELECT *
    FROM {{ ref('driver_name_corrections') }}

),

renamed AS (

    SELECT
        ID_DRIVER,
        FORENAME AS corrected_forename,
        SURNAME AS corrected_surname

    FROM source

)

SELECT * FROM renamed