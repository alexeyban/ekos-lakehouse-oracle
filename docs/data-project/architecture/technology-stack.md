---
title: "Technology stack"
order: 31
ekos_generated: true
doc_id: SA-STACK
purpose: "Every technology in use with its version."
owner: "Solution Architect"
status: generated
version: 1.a2fda2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Technology stack

Every technology the product runs on, with the version the deployment pins. A version nothing pins is said to be so.

| Technology | Version | Role | Where the version comes from |
|---|---|---|---|
| Oracle Database | `21.3.0-slim` | relational database | `../testbed/docker-compose.oracle.yml` |
| AWS CLI | `2.36.44` | one-shot set-up job | `../src/ekos-lakehouse/deploy/docker-compose.lakehouse.yml` |
| Dagster | `1.13.26` | orchestrator: schedules bronze loads, dbt builds and maintenance | `../src/ekos-lakehouse/deploy/docker-compose.lakehouse.yml` |
| OpenTelemetry Collector | `0.161.0` | receives health metrics | `../src/ekos-lakehouse/deploy/docker-compose.lakehouse.yml` |
| Apache Polaris | `1.8.0` | Iceberg REST catalog | `../src/ekos-lakehouse/deploy/docker-compose.lakehouse.yml` |
| curl | `8.22.0` | one-shot set-up job | `../src/ekos-lakehouse/deploy/docker-compose.lakehouse.yml` |
| PostgreSQL with pgvector | `0.8.7-pg18-trixie` | relational database | `../src/ekos-lakehouse/deploy/docker-compose.lakehouse.yml` |
| SeaweedFS | `4.48` | S3 object storage for Iceberg data and metadata | `../src/ekos-lakehouse/deploy/docker-compose.lakehouse.yml` |
| Trino | `483` | query engine: moves source rows into Iceberg, runs the dbt SQL | `../src/ekos-lakehouse/deploy/docker-compose.lakehouse.yml` |
| dbt | `not recorded` | transforms (adapter `dbt-trino`) | `dbt/` (dbt's `manifest.json`) |
| Apache Iceberg | — | table format of every layer (Parquet files) | lock: `target-catalog` |
