---
title: "Runbooks"
order: 80
ekos_generated: true
doc_id: OPS-RB
purpose: "One runbook per pipeline - run time, freshness, retries, idempotency, recovery."
owner: "Platform Engineer"
status: generated
version: 1.4ff388
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Runbooks

One runbook per pipeline. Everyday commands and what to do per health state are below.

| Pipeline | Dagster job | Schedule | Run time |
|---|---|---|---|
| [Load and build](../../operations/runbooks/bronze.md) | `bronze` | `0 * * * *` | no run recorded in the evidence (run `lakehouse_docs collect` after a run) |
| [Iceberg maintenance](../../operations/runbooks/maintenance.md) | `bronze_maintenance_job` | `0 3 * * *` | not measured: this job writes no run report |

## Everyday commands

```bash
ekos-lakehouse lakehouse doctor            # which services answer
ekos-lakehouse lakehouse status            # health per table and layer
ekos-lakehouse lakehouse runs              # every recorded run
ekos-lakehouse lakehouse reconcile         # V1–V3 with a planted control
ekos-lakehouse lakehouse check --lint      # lineage, coverage, drift, lint
ekos-lakehouse lakehouse sync              # apply safe source changes, propose the rest
ekos-lakehouse lakehouse proposals         # what waits for a merge
ekos-lakehouse lakehouse reload --table <schema.table>   # full reload on the next run
```

Schedules: bronze `0 * * * *`, maintenance `0 3 * * *`.

## Contacts and escalation

<!-- ekos:manual id="runbook-contacts" -->
_On-call rotation, escalation path, source-system DBA contact._
<!-- /ekos:manual -->

## Known issues

<!-- ekos:manual id="runbook-known-issues" -->
_Recurring incidents and their fixes._
<!-- /ekos:manual -->
