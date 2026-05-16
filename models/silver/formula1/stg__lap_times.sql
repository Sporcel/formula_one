WITH source AS (

    SELECT *

    FROM {{ source('kaggle_f1', 'laptimes') }}

),

renamed AS (

    SELECT
        RACEID AS id_race,
        DRIVERID AS ID_DRIVER,
        LAP,
        POSITION,
        TIME,
        MILLISECONDS,
        LOAD_TIMESTAMP

    FROM source

)

SELECT * FROM renamed