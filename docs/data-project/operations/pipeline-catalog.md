---
title: "Pipeline catalog"
order: 85
ekos_generated: true
doc_id: PR-CAT
purpose: "Every job with schedule, inputs, outputs, owner, freshness SLA and recorded runs."
owner: "Data Engineer"
status: generated
version: 1.1b5c05
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Pipeline catalog

Every job the pipeline runs: what triggers it, what it reads and writes, who owns it, its freshness target and its recorded runs. What to do when one fails is in the [runbooks](../operations/runbooks/index.md); how bad records are treated is on [error handling](../operations/error-handling.md).

| Job | Kind | Schedule | Inputs | Outputs | Owner | Freshness SLA | Last run | Recorded time |
|---|---|---|---|---|---|---|---|---|
| bronze loads | Dagster assets (group `bronze`) in job `bronze` | `0 * * * *` | 849 source table(s) in `idempiere` | 849 bronze table(s) | _not stated (`owners` in lakehouse-docs.toml)_ | — | — | — |
| silver models | dbt selection `models/silver`, `dbt build` in job `bronze` | `0 * * * *` | bronze tables | 849 model(s) | _not stated (`owners` in lakehouse-docs.toml)_ | — | — | — |
| gold marts | dbt selection `models/gold`, `dbt build` in job `bronze` | `0 * * * *` | silver models | 4 model(s) | _not stated (`owners` in lakehouse-docs.toml)_ | — | — | — |
| health | Dagster asset `lakehouse/health` in job `bronze` | `0 * * * *` | every load and build | alerts, metrics, health states | _not stated (`owners` in lakehouse-docs.toml)_ | — | — | — |
| Iceberg maintenance | Dagster job `bronze_maintenance_job` | `0 3 * * *` | bronze tables | compacted files, expired snapshots | _not stated (`owners` in lakehouse-docs.toml)_ | — | — | — |

> No run evidence collected: last run and time are empty (run `python -m lakehouse_docs collect`).

## Jobs by layer

```mermaid
flowchart LR
  cron1(("0 * * * *"))
  cron2(("0 3 * * *"))
  subgraph job_bronze["job: bronze"]
    bronze["bronze loads<br/>849 tables"]
    silver["silver<br/>849 models"]
    gold["gold<br/>4 marts"]
    health["health"]
  end
  cron1 --> bronze
  bronze --> silver
  silver --> gold
  gold --> health
  maint["job: bronze_maintenance_job<br/>Iceberg maintenance"]
  cron2 --> maint
```
