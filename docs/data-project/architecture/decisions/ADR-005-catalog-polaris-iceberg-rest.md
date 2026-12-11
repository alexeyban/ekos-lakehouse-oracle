---
title: "ADR-005 — Catalog: Polaris (Iceberg REST)"
order: 35
ekos_generated: true
doc_id: ADR
purpose: "One record per decision - context, decision, alternatives, rationale, consequences, status."
owner: "Solution Architect"
status: generated
version: 1.2f1036
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADR-005 — Catalog: Polaris (Iceberg REST)

- **Status:** Accepted
- **Kind:** platform

## Context

Open REST catalog. Settings in the plan: `target-catalog`: `iceberg`; `namespace-prefix`: `bronze_idem_`.

## Decision

Bronze, silver and gold are Iceberg tables in Polaris.

## Alternatives

<!-- ekos:manual id="adr-005-alternatives" -->
_The options considered and why they were not taken._
<!-- /ekos:manual -->

## Rationale

<!-- ekos:manual id="adr-005-rationale" -->
_Why this option: the forces that decided it._
<!-- /ekos:manual -->

## Consequences

Pin versions; REST catalogs evolve fast.
