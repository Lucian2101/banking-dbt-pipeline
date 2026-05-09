{% macro classify_amount(column_name) %}
    CASE 
        WHEN {{ column_name }} < 100    THEN 'micro'
        WHEN {{ column_name }} < 1000   THEN 'small'
        WHEN {{ column_name }} < 10000  THEN 'medium'
        ELSE 'large'
    END
{% endmacro %}