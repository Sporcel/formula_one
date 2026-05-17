{% macro time_to_milliseconds(time_column) %}

    CASE
        WHEN {{ time_column }} IS NULL THEN NULL
        WHEN {{ time_column }} = '\N' THEN NULL
        WHEN TRIM({{ time_column }}) = '' THEN NULL

        /*
            Formato esperado:
            - '1:23.456'
            - '23.456'
        */

        WHEN POSITION(':' IN {{ time_column }}) > 0 THEN
            (
                TRY_TO_NUMBER(SPLIT_PART({{ time_column }}, ':', 1)) * 60 * 1000
                +
                TRY_TO_NUMBER(SPLIT_PART(SPLIT_PART({{ time_column }}, ':', 2), '.', 1)) * 1000
                +
                TRY_TO_NUMBER(SPLIT_PART(SPLIT_PART({{ time_column }}, ':', 2), '.', 2))
            )

        WHEN POSITION('.' IN {{ time_column }}) > 0 THEN
            (
                TRY_TO_NUMBER(SPLIT_PART({{ time_column }}, '.', 1)) * 1000
                +
                TRY_TO_NUMBER(SPLIT_PART({{ time_column }}, '.', 2))
            )

        ELSE NULL
    END

{% endmacro %}