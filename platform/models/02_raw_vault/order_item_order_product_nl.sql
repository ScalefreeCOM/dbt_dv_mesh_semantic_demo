{{ config(
    materialized='incremental',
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
