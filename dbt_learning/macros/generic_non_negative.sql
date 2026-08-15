{% test generic_non_negative(model, column_name, compare_column) %}
SELECT 
    *
    FROM {{model}}
    where {{column_name}} < 0 and {{compare_column }} < 0
{% endtest %}