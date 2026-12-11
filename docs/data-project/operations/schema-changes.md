---
title: "Schema changes"
order: 83
ekos_generated: true
doc_id: OPS-CHG
purpose: "Source schema changes detected at run time and the pipeline's change log."
owner: "Data Engineer"
status: generated
version: 1.b87b04
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Schema changes

Source changes are classified each run. Safe classes are committed; breaking classes become proposals with their impact (the silver columns and tests they reach).

## Waiting for a merge

_Not collected._

## Applied changes (git history)

_None._

## Policy

| Change in source | Default action |
|---|---|
| New table | auto: bronze + silver generated |
| New nullable column | auto: Iceberg ADD COLUMN |
| Safe widening (int → bigint, …) | auto: type promotion |
| New NOT NULL column / default | proposal: backfill decision |
| Column rename | proposal: rename, never drop + add |
| Column or table drop | proposal with impact |
| Narrowing / incompatible type | proposal; table paused |
| Key change | proposal; silver dedup paused |
| Watermark trigger changed | proposal |

Overrides live in `[extensions.lakehouse.policy]`.
