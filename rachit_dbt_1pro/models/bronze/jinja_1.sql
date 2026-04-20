select * from {{ref('bronze_customer')}}

{# 
{%- set var_name = "rachit nagda" -%}
{{ var_name }}



{% set apple = ["apple1","McUntosh","apple3","apple4"] %}

{% for i in apple %}
    {{ i }}
{% endfor %}



{% set apple = ["apple1","McIntosh","apple3","apple4"] %}

{% for i in apple %}
    {%- if i != 'McIntosh' -%}

        {{i}}

    {%- else -%}

       I hate {{- i -}}
    
    {% endif %}

{% endfor %} #}