{{
    config(
        materialized='incremental',
        unique_key='metric_date',
        on_schema_change='fail',
        pre_hook="{% if not is_incremental() %}CALL SYSTEM$WAIT(60);{% endif %}"
    )
}}

with orders as (
    select * from {{ ref('stg_orders') }}
),

lineitems as (
    select * from {{ ref('stg_lineitem') }}
),

customers as (
    select * from {{ ref('stg_customer') }}
),

parts as (
    select * from {{ ref('stg_part') }}
),

order_details as (
    select
        o.order_date,
        o.order_key,
        o.customer_key,
        o.order_status,
        o.total_price,
        c.market_segment,
        c.account_balance,
        li.line_number,
        li.quantity,
        li.extended_price,
        li.discount,
        li.tax,
        li.ship_date,
        li.receipt_date,
        p.part_name,
        p.manufacturer,
        p.brand
    from orders o
    inner join lineitems li on o.order_key = li.order_key
    inner join customers c on o.customer_key = c.customer_key
    inner join parts p on li.part_key = p.part_key

    {% if is_incremental() %}
        -- Only process orders from the last 7 days on incremental runs
        where o.order_date >= (select max(metric_date) from {{ this }})
    {% endif %}
),

daily_metrics as (
    select
        order_date as metric_date,
        count(distinct order_key) as total_orders,
        count(distinct customer_key) as unique_customers,
        sum(quantity) as total_quantity_ordered,
        sum(extended_price) as total_extended_price,
        sum({{ finance_line_revenue('extended_price', 'discount', 'tax', include_tax=false) }}) as total_discounted_price,
        sum({{ finance_line_revenue('extended_price', 'discount', 'tax') }}) as total_revenue,
        avg(extended_price) as avg_extended_price,
        avg(discount) as avg_discount_rate,
        count(distinct case when order_status = 'F' then order_key end) as fulfilled_orders,
        count(distinct case when order_status = 'O' then order_key end) as open_orders,
        count(distinct case when order_status = 'P' then order_key end) as pending_orders,
        count(distinct manufacturer) as unique_manufacturers,
        count(distinct brand) as unique_brands,
        avg(account_balance) as avg_customer_balance,
        -- Calculate average days between order and ship
        avg(datediff(day, order_date, ship_date)) as avg_days_to_ship,
        -- Calculate average days between ship and receipt
        avg(datediff(day, ship_date, receipt_date)) as avg_days_ship_to_receipt,
        current_timestamp() as updated_at
    from order_details
    {{ dbt_utils.default__group_by(1) }}
)

select * from daily_metrics
