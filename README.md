# Automated Job Postings Pipeline (v1) - dbt + DuckDB

![dbt pipeline] (img/dbt_pipeline.png)

A public dbt + DuckDB pipeline over ~692k real job postings, rebuilt and republished automatically on every push.

- Models the raw postings into tested, documented insight marts
- Publishes the docs site and the finished warehouse — open to anyone, no credentials
- Runs itself on GitHub Actions: every push and every Monday

> **v1 of this pipeline**  — everything free and local-friendly: DuckDB as the warehouse, GitHub Actions as the scheduler. [v2](../project_2/) rebuilds it production-grade on Databricks.

| What I Built | How I Implemented | Where to Look |
|---|---|---|
| **dbt pipeline** | sources → cleaned model → insight marts | `analytics/models/` |
(analytics/models/)
| **Data tests** | `unique` / `not_null` on every mart grain | `schema.yml` |(analytics/models/schema.yml)
| **Hosted dbt docs** | lineage, descriptions, column tests | [Live docs site](https://manojitgordon.github.io/dbt_duckdb_analytics_engineering/) |
| **Public CI** | build + test + publish on every push | [Actions workflow](https://github.com/manojitgordon/dbt_duckdb_analytics_engineering/blob/main/.github/workflows/dbt_build.yml) |
| **Environments** | local dev vs CI prod targets | `ci/profiles.yml` |(ci/profiles.yml )
| **Published warehouse** | one `ATTACH`, queryable by anyone | [Query it](#query-the-published_warehouse) |


![dag pipeline](img/dag_pipeline.png)