-- {% macro random_macro11() %}

-- {{ log('bla', info=True) }}

-- {% endmacro %}


{% macro random_macro() %}

{% set query %}
select
    distinct token_address
from {{ ref('stg_token_transfers') }}
limit 10

{% endset %}

{% if execute %} -- execution phase, not parsing phase

{% set results = run_query(query) %}

{% set result_list = results.columns[0].values() %}

{% else %} -- parsing phase, not execution phase

{% set result_list = [] %}

{% endif %}

{% set sql = [] %}

{% for i in result_list %}

{% do sql.append("'"~i~"'") %}

{% endfor %}

{{ log(sql | join(','), info=True) }}

{{ return(sql | join(',')) }}

{% endmacro %}


