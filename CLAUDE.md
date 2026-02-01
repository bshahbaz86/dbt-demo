# CLAUDE.md

This file provides guidance to Claude Code when working with code in this repository.

## Project overview

This is a dbt project named `finance` that transforms TPC-H benchmark data. It uses Snowflake as the data warehouse and follows a layered architecture.

## Common commands

```shell
dbt run                              # Run all models
dbt run --select model_name          # Run specific model
dbt run --full-refresh               # Full refresh for incremental models
dbt test                             # Run tests
dbt docs generate                    # Generate documentation
dbt docs serve                       # Serve docs locally
dbt deps                             # Install packages
```

## Project structure

```
models/
  source/           # Source definitions (YAML only, no SQL)
  intermediate/     # Staging models (views, private access)
  mart/             # Analytics models (tables, public access)
macros/             # Reusable SQL macros
data/               # Seed files
tests/              # Custom tests
```

## Model layers

| Layer | Directory | Materialization | Access | Purpose |
|-------|-----------|-----------------|--------|---------|
| Source | `models/source/` | N/A | private | Source definitions only |
| Intermediate | `models/intermediate/` | view | private | Staging and transformation |
| Mart | `models/mart/` | table | public | Analytics-ready tables |

## Style guides

Follow the project style guides located in `style_guides/`:

| Guide | Purpose |
|-------|---------|
| `style_guides/dbt_model_style.md` | dbt model organization, naming, and structure |
| `style_guides/SQL_style.md` | SQL formatting and best practices |
| `style_guides/YAML_style.md` | YAML configuration standards |
| `style_guides/JINJA_style.md` | Jinja templating conventions |
| `style_guides/PYTHON_style.md` | Python model standards |

When writing models, configurations, or documentation in this project, refer to the appropriate style guide in `style_guides/`.
