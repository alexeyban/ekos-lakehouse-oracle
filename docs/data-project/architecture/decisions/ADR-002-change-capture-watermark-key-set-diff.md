---
title: "ADR-002 — Change capture: watermark + key-set diff"
order: 32
ekos_generated: true
doc_id: ADR
purpose: "One record per decision - context, decision, alternatives, rationale, consequences, status."
owner: "Solution Architect"
status: generated
version: 1.8776f2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADR-002 — Change capture: watermark + key-set diff

- **Status:** Accepted
- **Kind:** platform

## Context

No Kafka/Debezium in a self-serve install. Settings in the plan: `watermarks`: .

## Decision

Incremental only where a BEFORE UPDATE trigger proves the watermark; deletes by key-set diff.

## Alternatives

<!-- ekos:manual id="adr-002-alternatives" -->
_The options considered and why they were not taken._
<!-- /ekos:manual -->

## Rationale

<!-- ekos:manual id="adr-002-rationale" -->
_Why this option: the forces that decided it._
<!-- /ekos:manual -->

## Consequences

Updates without a proven watermark need full loads; reconciliation catches divergence.
