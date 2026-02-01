{% macro finance_line_revenue(extended_price, discount, tax, include_tax=true) -%}
    {#
        Finance-approved revenue calculation used across marts.
        - `extended_price` should be the pre-discount line amount.
        - `discount` should be a decimal between 0 and 1 (e.g., 0.05 for 5%).
        - `tax` should be the tax rate as a decimal; set `include_tax=false` when you only need discounted price.
        This business logic is consistently applied across models making it easy to evolve logic over time (e.g., if tax handling changes).
    #}
    (
        ({{ extended_price }} * (1 - {{ discount }}))
        {%- if include_tax %} * (1 + {{ tax }}){%- endif %}
    )
{%- endmacro %}
