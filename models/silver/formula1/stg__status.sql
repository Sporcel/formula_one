WITH results AS (

    SELECT *
    FROM {{ ref('base__results') }}

),

distinct_status AS (

    SELECT DISTINCT
        STATUS
    FROM results
    WHERE STATUS IS NOT NULL

),

final AS (

    SELECT
        MD5(UPPER(TRIM(STATUS))) AS ID_STATUS,
        STATUS,
        CURRENT_TIMESTAMP() AS LOAD_TIMESTAMP

    FROM distinct_status

)

SELECT * FROM final