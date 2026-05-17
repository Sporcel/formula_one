WITH status AS (

    SELECT *
    FROM {{ ref('stg__status') }}

),

final AS (

    SELECT
        ID_STATUS,
        STATUS

    FROM status

)

SELECT * FROM final