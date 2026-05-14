{{ config(materialized='table') }}

WITH drivers AS (

    SELECT *
    FROM {{ ref('base__drivers') }}

),

final AS (

    SELECT
        ID_DRIVER,
        REF_DRIVER,

        FORENAME,
        SURNAME,
        FORENAME || ' ' || SURNAME AS DRIVER_FULL_NAME,

        NUMBER,
        CODE,
        DOB,
        NATIONALITY,

        LOAD_TIMESTAMP

    FROM drivers

)

SELECT * FROM final