# dbt Demo Project - Snowflake Sample Data

This dbt project demonstrates best practices using TPC-H data from Snowflake Sample Data.

## Project Structure

```
models/
├── source/          # Source configurations
│   └── src_tpch.yml
├── intermediate/    # Staging models (views)
│   ├── stg_orders.sql
│   ├── stg_lineitem.sql
│   ├── stg_customer.sql
│   ├── stg_part.sql
│   └── schema.yml
└── mart/           # Analytics models (tables/incremental)
    ├── daily_order_metrics.sql
    └── schema.yml
```

## Models Overview

### Source Layer
- **src_tpch.yml**: References Snowflake Sample Data TPC-H tables (SNOWFLAKE_SAMPLE_DATA.TPCH_SF1)
  - orders
  - lineitem
  - customer
  - part

### Intermediate Layer (Materialized as Views)
- **stg_orders**: Standardized orders with renamed columns
- **stg_lineitem**: Standardized line items with renamed columns
- **stg_customer**: Standardized customers with renamed columns
- **stg_part**: Standardized parts with renamed columns

### Mart Layer
- **daily_order_metrics**: Incremental table demonstrating efficient change processing
  - Aggregates daily order metrics including revenue, quantities, and fulfillment status
  - Uses incremental materialization to process only new dates on subsequent runs
  - Includes comprehensive data tests and column documentation for catalog

## Key Features Demonstrated

### 1. Incremental Processing
The `daily_order_metrics` model uses incremental materialization:
- On first run: processes all historical data
- On subsequent runs: only processes data since the last run
- Configured with `unique_key='metric_date'` for efficient updates

### 2. Data Quality Tests
Comprehensive testing on the incremental model:
- Uniqueness tests on primary key
- Not null constraints on critical fields
- Custom business logic tests

### 3. Documentation for Catalog
All models include:
- Model-level descriptions
- Column-level descriptions
- Data lineage through dbt

### 4. Appropriate Materializations
- **Source**: References only (no materialization)
- **Intermediate**: Views for lightweight transformation
- **Mart**: Tables/Incremental for analytics performance

## Running the Project

```bash
# Run all models
dbt run

# Run only the incremental model
dbt run --select daily_order_metrics

# Run only the full load
dbt run --select daily_order_metrics --full-refresh


# Run tests
dbt test

# Generate documentation
dbt docs generate
dbt docs serve
```

## Demo Talking Points

1. **Incremental Efficiency**: Show how the model processes only new data after the initial load
2. **Data Quality**: Demonstrate the test results and how dbt catches data issues
3. **Documentation**: Show the generated catalog with column descriptions and lineage
4. **Best Practices**: Highlight the three-layer structure (source → intermediate → mart)
