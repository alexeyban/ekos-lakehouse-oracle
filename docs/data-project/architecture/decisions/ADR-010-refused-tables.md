---
title: "ADR-010 — Refused tables"
order: 40
ekos_generated: true
doc_id: ADR
purpose: "One record per decision - context, decision, alternatives, rationale, consequences, status."
owner: "Solution Architect"
status: generated
version: 2.956f16
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADR-010 — Refused tables

This decision record says what was decided about the review, why, and what follows from it.

- **Status:** Accepted
- **Kind:** review

## Context

A table with any column that has no faithful Iceberg landing would lose data in bronze.

## Decision

1 tables are refused whole; bronze never drops a column.

## Consequences

Their data is not in the lakehouse until the landing is solved.

## Evidence

| Table | Reasons |
|---|---|
| `ADEMPIERE.C_CONVERSION_RATE` | MULTIPLYRATE (NUMBER): unconstrained NUMBER whose data uses precision 39, scale 38: more digits than Iceberg's 38 (a stored division result?); DIVIDERATE (NUMBER): unconstrained NUMBER whose data uses precision 40, scale 39: more digits than Iceberg's 38 (a stored division result?) |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="adr-010-alternatives" -->
<!-- The options considered and why they were not taken. -->
<!-- /ekos:manual -->
<!-- ekos:manual id="adr-010-rationale" -->
<!-- Why this option: the forces that decided it. -->
<!-- /ekos:manual -->
