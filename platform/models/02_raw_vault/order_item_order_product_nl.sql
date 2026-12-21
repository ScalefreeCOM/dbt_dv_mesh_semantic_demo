{#- The payload (quantity, unit_price_at_order, discount_pct) was added after this link
    already existed: existing tables need one `dbt build --full-refresh -s order_item_order_product_nl`.
    on_schema_change='fail' stops an incremental run on such a table here, with a clear message.
    pre_clone='never': CI builds it from scratch instead of cloning a table without the payload. -#}
{{ config(
    materialized='incremental',
    on_schema_change='fail',
    state={'pre_clone': 'never'},
    tags=['link', 'non_historized', 'raw_vault']
) }}

{%- set yaml_metadata -%}
source_models:
    - name: stg__oms__raw_order_items
link_hashkey: hk_order_item_order_product_nl
foreign_hashkeys:
    - hk_order_item_h
    - hk_order_h
    - hk_product_h
payload:
    - quantity
    - unit_price_at_order
    - discount_pct
{%- endset -%}

{{ datavault4dbt.nh_link(yaml_metadata=yaml_metadata) }}
