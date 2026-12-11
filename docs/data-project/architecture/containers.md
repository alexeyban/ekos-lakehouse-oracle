---
title: "Containers (C4 level 2)"
order: 27
ekos_generated: true
doc_id: SA-C4-2
purpose: "The deployed services with technology, version and purpose."
owner: "Solution Architect"
status: generated
version: 1.bc766e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Containers (C4 level 2)

C4 level 2: the containers of the declared deployment, each with its technology, version and purpose.

```mermaid
C4Container
  title Containers: EKOS Lakehouse
  System_Boundary(b____src_ekos_lakehouse_deploy_docker_compose_lakehouse_yml, "../src/ekos-lakehouse/deploy/docker-compose.lakehouse.yml") {
    Container(___src_ekos_lakehouse_deploy_docker_compose_lakehouse_yml_lh_bucket, "lh-bucket", "AWS CLI 2.36.44", "one-shot set-up job")
    Container(___src_ekos_lakehouse_deploy_docker_compose_lakehouse_yml_lh_dagster, "lh-dagster", "Dagster 1.13.26", "orchestrator: schedules bronze loads · dbt builds and maintenance")
    Container(___src_ekos_lakehouse_deploy_docker_compose_lakehouse_yml_lh_otel, "lh-otel", "OpenTelemetry Collector 0.161.0", "receives health metrics")
    Container(___src_ekos_lakehouse_deploy_docker_compose_lakehouse_yml_lh_polaris, "lh-polaris", "Apache Polaris 1.8.0", "Iceberg REST catalog")
    Container(___src_ekos_lakehouse_deploy_docker_compose_lakehouse_yml_lh_polaris_setup, "lh-polaris-setup", "curl 8.22.0", "one-shot set-up job")
    ContainerDb(___src_ekos_lakehouse_deploy_docker_compose_lakehouse_yml_lh_postgres, "lh-postgres", "PostgreSQL with pgvector 0.8.7-pg18-trixie", "relational database")
    ContainerDb(___src_ekos_lakehouse_deploy_docker_compose_lakehouse_yml_lh_seaweedfs, "lh-seaweedfs", "SeaweedFS 4.48", "S3 object storage for Iceberg data and metadata")
    Container(___src_ekos_lakehouse_deploy_docker_compose_lakehouse_yml_lh_trino, "lh-trino", "Trino 483", "query engine: moves source rows into Iceberg · runs the dbt SQL")
  }
  System_Boundary(b____stack_docker_compose_dagster_yml, "../stack/docker-compose.dagster.yml") {
    Container(___stack_docker_compose_dagster_yml_dagster, "dagster", "Dagster 1.13.26", "orchestrator: schedules bronze loads · dbt builds and maintenance")
  }
  System_Boundary(b____testbed_docker_compose_oracle_yml, "../testbed/docker-compose.oracle.yml") {
    ContainerDb(___testbed_docker_compose_oracle_yml_oracle_xe, "oracle-xe", "Oracle Database 21.3.0-slim", "relational database")
  }
  Rel(___src_ekos_lakehouse_deploy_docker_compose_lakehouse_yml_lh_bucket, ___src_ekos_lakehouse_deploy_docker_compose_lakehouse_yml_lh_seaweedfs, "uses")
  Rel(___src_ekos_lakehouse_deploy_docker_compose_lakehouse_yml_lh_polaris, ___src_ekos_lakehouse_deploy_docker_compose_lakehouse_yml_lh_bucket, "uses")
  Rel(___src_ekos_lakehouse_deploy_docker_compose_lakehouse_yml_lh_polaris_setup, ___src_ekos_lakehouse_deploy_docker_compose_lakehouse_yml_lh_polaris, "uses")
  Rel(___src_ekos_lakehouse_deploy_docker_compose_lakehouse_yml_lh_trino, ___src_ekos_lakehouse_deploy_docker_compose_lakehouse_yml_lh_polaris_setup, "uses")
  Rel(___src_ekos_lakehouse_deploy_docker_compose_lakehouse_yml_lh_trino, ___src_ekos_lakehouse_deploy_docker_compose_lakehouse_yml_lh_postgres, "uses")
```

| Container | File | Technology | Version | Purpose | Depends on |
|---|---|---|---|---|---|
| `oracle-xe` | `../testbed/docker-compose.oracle.yml` | Oracle Database | `21.3.0-slim` | relational database | — |
| `lh-bucket` | `../src/ekos-lakehouse/deploy/docker-compose.lakehouse.yml` | AWS CLI | `2.36.44` | one-shot set-up job | `lh-seaweedfs` |
| `lh-dagster` | `../src/ekos-lakehouse/deploy/docker-compose.lakehouse.yml` | Dagster | `1.13.26` | orchestrator: schedules bronze loads, dbt builds and maintenance | — |
| `lh-otel` | `../src/ekos-lakehouse/deploy/docker-compose.lakehouse.yml` | OpenTelemetry Collector | `0.161.0` | receives health metrics | — |
| `lh-polaris` | `../src/ekos-lakehouse/deploy/docker-compose.lakehouse.yml` | Apache Polaris | `1.8.0` | Iceberg REST catalog | `lh-bucket` |
| `lh-polaris-setup` | `../src/ekos-lakehouse/deploy/docker-compose.lakehouse.yml` | curl | `8.22.0` | one-shot set-up job | `lh-polaris` |
| `lh-postgres` | `../src/ekos-lakehouse/deploy/docker-compose.lakehouse.yml` | PostgreSQL with pgvector | `0.8.7-pg18-trixie` | relational database | — |
| `lh-seaweedfs` | `../src/ekos-lakehouse/deploy/docker-compose.lakehouse.yml` | SeaweedFS | `4.48` | S3 object storage for Iceberg data and metadata | — |
| `lh-trino` | `../src/ekos-lakehouse/deploy/docker-compose.lakehouse.yml` | Trino | `483` | query engine: moves source rows into Iceberg, runs the dbt SQL | `lh-polaris-setup`, `lh-postgres` |
| `dagster` | `../stack/docker-compose.dagster.yml` | Dagster | `1.13.26` | orchestrator: schedules bronze loads, dbt builds and maintenance | — |
