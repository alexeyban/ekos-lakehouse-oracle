---
title: "Runbook — Iceberg maintenance"
order: 81
ekos_generated: true
doc_id: OPS-RB
purpose: "One runbook per pipeline - run time, freshness, retries, idempotency, recovery."
owner: "Platform Engineer"
status: generated
version: 2.cecae0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Runbook — Iceberg maintenance

> **No run evidence collected yet.** Run `python -m lakehouse_docs collect` (see the docs tool README) and regenerate: this page then shows the latest reconciliation, test, quality and health results.

|  |  |
|---|---|
| Dagster job | `bronze_maintenance_job` |
| Schedule | `0 3 * * *` |
| What it does | compact files, expire snapshots and remove orphan files of every bronze table |
| Expected run time | not measured: this job writes no run report |
| Freshness target | — |
| Retry policy | none in the orchestrator: a failed asset is retried by the next scheduled run |
| Idempotency | every step is safe to repeat |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="runbook-maintenance-recipients" -->
<!-- Who is paged when this pipeline fails, and the escalation path. -->
<!-- /ekos:manual -->
