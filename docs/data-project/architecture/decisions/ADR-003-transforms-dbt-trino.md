---
title: "ADR-003 — Transforms: dbt-trino"
order: 33
ekos_generated: true
doc_id: ADR
purpose: "One record per decision - context, decision, alternatives, rationale, consequences, status."
owner: "Solution Architect"
status: generated
version: 1.43ab81
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADR-003 — Transforms: dbt-trino

- **Status:** Accepted
- **Kind:** platform

## Context

Readable, testable code that EKOS can compile back for lineage.

## Decision

Silver generated deterministically; gold drafted from descriptions.

## Alternatives

<!-- ekos:manual id="adr-003-alternatives" -->
_The options considered and why they were not taken._
<!-- /ekos:manual -->

## Rationale

<!-- ekos:manual id="adr-003-rationale" -->
_Why this option: the forces that decided it._
<!-- /ekos:manual -->

## Consequences

Hand edits are detected as drift and kept, not overwritten.
