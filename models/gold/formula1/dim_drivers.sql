{{ config(materialized='table') }}

WITH drivers AS (

    SELECT *
    FROM {{ ref('base__drivers') }}

),

final AS (

    SELECT
        ID_DRIVER,
        FORENAME || ' ' || SURNAME AS DRIVER_FULL_NAME

    FROM drivers

)

SELECT * FROM final