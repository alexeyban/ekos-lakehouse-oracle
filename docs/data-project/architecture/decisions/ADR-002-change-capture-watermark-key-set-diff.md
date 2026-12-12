---
title: "ADR-002 — Change capture: watermark + key-set diff"
order: 32
ekos_generated: true
doc_id: ADR
purpose: "One record per decision - context, decision, alternatives, rationale, consequences, status."
owner: "Solution Architect"
status: generated
version: 2.51630d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADR-002 — Change capture: watermark + key-set diff

This decision record says what was decided about the platform, why, and what follows from it.

- **Status:** Accepted
- **Kind:** platform

## Context

No Kafka/Debezium in a self-serve install. Settings in the plan: `watermarks`: .

## Decision

Incremental only where a BEFORE UPDATE trigger proves the watermark; deletes by key-set diff.

## Consequences

Updates without a proven watermark need full loads; reconciliation catches divergence.

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="adr-002-alternatives" -->
<!-- The options considered and why they were not taken. -->
<!-- /ekos:manual -->
<!-- ekos:manual id="adr-002-rationale" -->
<!-- Why this option: the forces that decided it. -->
<!-- /ekos:manual -->
