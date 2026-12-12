---
title: "Deployment"
order: 29
ekos_generated: true
doc_id: SA-DEPL
purpose: "Where each container runs and how it is deployed."
owner: "Solution Architect"
status: generated
version: 2.38c8b5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Deployment

Where the containers run, from the declared deployment files. Environment variables are listed by name only.

Files read: `../testbed/docker-compose.oracle.yml`, `../src/ekos-lakehouse/deploy/docker-compose.lakehouse.yml`, `../stack/docker-compose.dagster.yml`.

| Service | File | Image | Ports | Network | Volumes | Memory limit | Environment (names) |
|---|---|---|---|---|---|---|---|
| `oracle-xe` | `../testbed/docker-compose.oracle.yml` | `gvenzl/oracle-xe:21.3.0-slim` | `127.0.0.1:51521:1521` | default | 1 | — | `ORACLE_PASSWORD`, `TZ` |
| `lh-bucket` | `../src/ekos-lakehouse/deploy/docker-compose.lakehouse.yml` | `amazon/aws-cli:2.36.44` | — | default | 0 | — | `AWS_ACCESS_KEY_ID`, `AWS_ENDPOINT_URL`, `AWS_REGION`, `AWS_SECRET_ACCESS_KEY` |
| `lh-dagster` | `../src/ekos-lakehouse/deploy/docker-compose.lakehouse.yml` | `ekos-lakehouse/dagster:1.13.26` | — | host | 2 | 1g | `DAGSTER_HOME`, `EKOS_LAKEHOUSE_BIN`, `EKOS_LH_PG_PASSWORD`, `EKOS_LH_PII_KEY`, `EKOS_LH_PROJECT`, `EKOS_LH_TRINO_URL`, `HOME` |
| `lh-otel` | `../src/ekos-lakehouse/deploy/docker-compose.lakehouse.yml` | `otel/opentelemetry-collector-contrib:0.161.0` | `127.0.0.1:54318:4318`, `127.0.0.1:58889:8889` | default | 1 | 256m | — |
| `lh-polaris` | `../src/ekos-lakehouse/deploy/docker-compose.lakehouse.yml` | `apache/polaris:1.8.0` | `127.0.0.1:58181:8181`, `127.0.0.1:58182:8182` | default | 0 | 1g | `AWS_ACCESS_KEY_ID`, `AWS_REGION`, `AWS_SECRET_ACCESS_KEY`, `POLARIS_BOOTSTRAP_CREDENTIALS`, `polaris.realm-context.realms`, `quarkus.otel.sdk.disabled` |
| `lh-polaris-setup` | `../src/ekos-lakehouse/deploy/docker-compose.lakehouse.yml` | `alpine/curl:8.22.0` | — | default | 1 | — | `CLIENT_ID`, `CLIENT_SECRET` |
| `lh-postgres` | `../src/ekos-lakehouse/deploy/docker-compose.lakehouse.yml` | `pgvector/pgvector:0.8.7-pg18-trixie` | `127.0.0.1:55433:5432` | default | 1 | 512m | `LANG`, `POSTGRES_DB`, `POSTGRES_PASSWORD`, `POSTGRES_USER`, `TZ` |
| `lh-seaweedfs` | `../src/ekos-lakehouse/deploy/docker-compose.lakehouse.yml` | `chrislusf/seaweedfs:4.48` | `127.0.0.1:58333:8333` | default | 2 | 1g | — |
| `lh-trino` | `../src/ekos-lakehouse/deploy/docker-compose.lakehouse.yml` | `trinodb/trino:483` | `127.0.0.1:58080:8080` | default | 1 | 2g | `AWS_ACCESS_KEY_ID`, `AWS_REGION`, `AWS_SECRET_ACCESS_KEY`, `CLIENT_ID`, `CLIENT_SECRET`, `ORA_PASSWORD`, `PG_PASSWORD` |
| `dagster` | `../stack/docker-compose.dagster.yml` | `ekos-lakehouse/dagster:1.13.26` | — | host | 5 | 2500m | `DAGSTER_HOME`, `EKOS_HOME`, `EKOS_LAKEHOUSE_BIN`, `EKOS_LH_PII_KEY`, `EKOS_LH_PROJECT`, `EKOS_LH_PROJECT_NAME`, `EKOS_LH_TRINO_URL`, `EKOS_ORACLE_PASSWORD`, `HOME`, `LD_LIBRARY_PATH` |

**Named volumes:** `oracle-xe-data` (../testbed/docker-compose.oracle.yml), `lh-pg-data` (../src/ekos-lakehouse/deploy/docker-compose.lakehouse.yml), `lh-s3-data` (../src/ekos-lakehouse/deploy/docker-compose.lakehouse.yml)

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="deployment-topology" -->
<!-- Production topology: hosts or cloud services, network zones, scaling, who can deploy. -->
<!-- /ekos:manual -->
