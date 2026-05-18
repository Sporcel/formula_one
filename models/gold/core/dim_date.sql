{% set today = modules.datetime.date.today().isoformat() %}

{{ dbt_date.get_date_dimension("1909-01-01", today) }}