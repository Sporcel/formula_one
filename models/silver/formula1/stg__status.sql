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
        {{ dbt_utils.generate_surrogate_key(['STATUS']) }} as ID_STATUS,
        STATUS

    FROM distinct_status

)

SELECT * FROM final