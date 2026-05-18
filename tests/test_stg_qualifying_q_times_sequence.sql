WITH qualifying AS (

    SELECT
        ID_QUALIFY,
        id_race,
        ID_DRIVER,
        ID_CONSTRUCTOR,
        POSITION,
        Q1,
        Q2,
        Q3
    FROM {{ ref('stg__qualifying') }}

)

SELECT
    ID_QUALIFY,
    id_race,
    ID_DRIVER,
    ID_CONSTRUCTOR,
    POSITION,
    Q1,
    Q2,
    Q3,

    CASE
        WHEN Q2 IS NOT NULL AND Q1 IS NULL
            THEN 'Q2 tiene tiempo pero Q1 es NULL'

        WHEN Q3 IS NOT NULL AND Q2 IS NULL
            THEN 'Q3 tiene tiempo pero Q2 es NULL'

        WHEN Q3 IS NOT NULL AND Q1 IS NULL
            THEN 'Q3 tiene tiempo pero Q1 es NULL'
    END AS FAILURE_REASON

FROM qualifying

WHERE
    (
        Q2 IS NOT NULL
        AND Q1 IS NULL
    )
    OR
    (
        Q3 IS NOT NULL
        AND (
            Q1 IS NULL
            OR Q2 IS NULL
        )
    )