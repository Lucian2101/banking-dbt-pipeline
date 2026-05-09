# Banking Analytics Pipeline

> End-to-end dbt transformation pipeline on Snowflake simulating a real banking data warehouse.

## Stack
| Tool | Role |
|------|------|
| dbt Core 1.11 | Transformation & testing layer |
| Snowflake | Cloud data warehouse |
| GitHub Actions | CI/CD pipeline |

## Architecture

RAW (Snowflake) → Staging → Marts

## Models

### Staging (views)
| Model | Source | Description |
|-------|--------|-------------|
| stg__accounts | raw_accounts | Cleaned accounts — normalized types, NULL handling |
| stg__clients | raw_clients | Normalized clients — segment, full_name, is_adult |
| stg__transactions | raw_transactions | Transactions — ABS amount, is_credit boolean |

### Marts (tables)
| Model | Type | Description |
|-------|------|-------------|
| dim_clients | table | Client dimension |
| dim_accounts | table | Account dimension with age_days |
| fct_transactions | incremental | Transaction fact table — merge strategy |
| mart_monthly_summary | table | Monthly aggregation per client with RANK |

## Lineage Graph
![Lineage](lineage.png)

## Tests
20 tests — 20 passing ✅
- unique, not_null on all PKs
- accepted_values on account_type and transaction_type
- not_null on critical measures

## Run
```bash
dbt deps
dbt build
dbt docs generate && dbt docs serve
```