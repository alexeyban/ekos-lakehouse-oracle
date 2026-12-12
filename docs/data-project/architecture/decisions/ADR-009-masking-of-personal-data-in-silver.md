---
title: "ADR-009 — Masking of personal data in silver"
order: 39
ekos_generated: true
doc_id: ADR
purpose: "One record per decision - context, decision, alternatives, rationale, consequences, status."
owner: "Solution Architect"
status: generated
version: 2.616c34
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADR-009 — Masking of personal data in silver

This decision record says what was decided about the review, why, and what follows from it.

- **Status:** Accepted
- **Kind:** review

## Context

The name classifier proposes personal-data columns; nothing is masked without approval.

## Decision

1 columns are masked in silver as approved in `[extensions.lakehouse.pii]`.

## Consequences

Bronze keeps source values: restrict bronze to the pipeline's service identities.

## Evidence

| Column | Method |
|---|---|
| `ADEMPIERE.AD_ORGINFO.EMAIL` | hmac |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="adr-009-alternatives" -->
<!-- The options considered and why they were not taken. -->
<!-- /ekos:manual -->
<!-- ekos:manual id="adr-009-rationale" -->
<!-- Why this option: the forces that decided it. -->
<!-- /ekos:manual -->
