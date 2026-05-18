{% macro clean_nulls(column_name) %}
    case
        when {{ column_name }} is null then null

        when regexp_replace(trim(cast({{ column_name }} as varchar)), '[[:cntrl:]]', '') in (
            '',
            '\\N',
            '\N',
            'NULL',
            'null',
            'N/A',
            'NA',
            'None',
            'none'
        ) then null

        else regexp_replace(trim(cast({{ column_name }} as varchar)), '[[:cntrl:]]', '')
    end
{% endmacro %}