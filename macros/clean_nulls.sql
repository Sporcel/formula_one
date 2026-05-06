{% macro clean_string_null(column_name) %}
    case
        when {{ column_name }} is null then null
        when trim(cast({{ column_name }} as varchar)) in (
            '',
            '\\N',
            'NULL',
            'null',
            'N/A',
            'NA',
            'None',
            'none'
        ) then null
        else trim(cast({{ column_name }} as varchar))
    end
{% endmacro %}