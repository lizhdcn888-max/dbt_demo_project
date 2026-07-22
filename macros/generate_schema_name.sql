{% macro generate_schema_name(custom_schema_name, node) -%}

    {%- set default_schema = target.schema -%}
    
    {# If we are running in production and a custom schema is defined, use ONLY the custom schema #}
    {%- if target.name == 'prod' and custom_schema_name is not none -%}

        {{ custom_schema_name | trim }}

    {# In dev or any other environment, concatenate them safely to keep sandboxes isolated #}
    {%- elif custom_schema_name is not none -%}

        {{ default_schema | trim }}_{{ custom_schema_name | trim }}

    {# If no custom schema is specified, default back to the profile schema #}
    {%- else -%}

        {{ default_schema | trim }}

    {%- endif -%}

{%- endmacro %}