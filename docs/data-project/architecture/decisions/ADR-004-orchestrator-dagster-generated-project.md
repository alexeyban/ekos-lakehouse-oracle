---
title: "ADR-004 — Orchestrator: Dagster (generated project)"
order: 34
ekos_generated: true
doc_id: ADR
purpose: "One record per decision - context, decision, alternatives, rationale, consequences, status."
owner: "Solution Architect"
status: generated
version: 1.32f599
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADR-004 — Orchestrator: Dagster (generated project)

- **Status:** Accepted
- **Kind:** platform

## Context

Asset model matches medallion layers. Settings in the plan: `bronze-schedule`: `0 * * * *`; `maintenance-schedule`: `0 3 * * *`.

## Decision

Dagster project generated outside the core.

## Alternatives

<!-- ekos:manual id="adr-004-alternatives" -->
_The options considered and why they were not taken._
<!-- /ekos:manual -->

## Rationale

<!-- ekos:manual id="adr-004-rationale" -->
_Why this option: the forces that decided it._
<!-- /ekos:manual -->

## Consequences

Replaceable later (e.g. Airflow).
