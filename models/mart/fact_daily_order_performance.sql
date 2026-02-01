{{ config(materialized='view') }}

with daily as (
    select * from {{ ref('daily_order_metrics') }}
),
-- Align numeric precision across all metrics so UNPIVOT sees a single type
coerced as (
    select
        metric_date,
        updated_at,
        total_orders::float as total_orders,
        unique_customers::float as unique_customers,
        total_quantity_ordered::float as total_quantity_ordered,
        total_extended_price::float as total_extended_price,
        total_discounted_price::float as total_discounted_price,
        total_revenue::float as total_revenue,
        avg_extended_price::float as avg_extended_price,
        avg_discount_rate::float as avg_discount_rate,
        fulfilled_orders::float as fulfilled_orders,
        open_orders::float as open_orders,
        pending_orders::float as pending_orders,
        unique_manufacturers::float as unique_manufacturers,
        unique_brands::float as unique_brands,
        avg_customer_balance::float as avg_customer_balance,
        avg_days_to_ship::float as avg_days_to_ship,
        avg_days_ship_to_receipt::float as avg_days_ship_to_receipt
    from daily
)

select
    metric_date,
    metric_name,
    metric_value,
    updated_at
from coerced
unpivot(
    metric_value for metric_name in (
        total_orders,
        unique_customers,
        total_quantity_ordered,
        total_extended_price,
        total_discounted_price,
        total_revenue,
        avg_extended_price,
        avg_discount_rate,
        fulfilled_orders,
        open_orders,
        pending_orders,
        unique_manufacturers,
        unique_brands,
        avg_customer_balance,
        avg_days_to_ship,
        avg_days_ship_to_receipt
    )
)
