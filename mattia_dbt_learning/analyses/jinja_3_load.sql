{# Loading: when loading data, you don't want two different notebooks for the initial load and subsequent incremental 
load; you want to have both logics in the same notebook. #}

{% set inc_flag = 1 %} 
{% set last_load = 3 %} {# Using now values in the date_sk column in the sales table #}
{% set cols_list = ["sales_id", "date_sk", "gross_amount"] %}

SELECT 
    {% for i in cols_list%}
        {{ i }} {% if not loop.last %}, {% endif %}
    {% endfor %}
FROM {{ ref('bronze_sales') }}

{% if inc_flag == 1 %}
    WHERE date_sk > {{ last_load }}
{% endif %}

