{%- set apples = ["Gala", "pink_lady","Fuji"] -%}
{% for  i in apples %}
    {% if i != "pink_lady" %}
            {{i}}
    {% endif %}
{% endfor %}
