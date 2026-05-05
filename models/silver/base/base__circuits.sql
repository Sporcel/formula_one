with 

source as(
    select * from {{source('kaggle_f1','circuits')}}

),

renamed as (

    select
        circuitid as circuit_id,
        CIRCUITREF as CIRCUIT_REF
    from source

)


select * from renamed