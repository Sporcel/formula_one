WITH source AS (

    SELECT *

    FROM {{ source('kaggle_f1', 'pitstops') }}

),

renamed AS (

    SELECT
        RACEID AS id_race,
        DRIVERID AS ID_DRIVER,
        STOP,
        LAP,
        TIME,
        DURATION,
        MILLISECONDS,
        LOAD_TIMESTAMP

    FROM source

)

SELECT * FROM renamed