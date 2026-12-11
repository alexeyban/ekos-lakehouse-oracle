---
title: "ADR-009 — Masking of personal data in silver"
order: 39
ekos_generated: true
doc_id: ADR
purpose: "One record per decision - context, decision, alternatives, rationale, consequences, status."
owner: "Solution Architect"
status: generated
version: 1.e7a534
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADR-009 — Masking of personal data in silver

- **Status:** Accepted
- **Kind:** review

## Context

The name classifier proposes personal-data columns; nothing is masked without approval.

## Decision

1 columns are masked in silver as approved in `[extensions.lakehouse.pii]`.

## Alternatives

<!-- ekos:manual id="adr-009-alternatives" -->
_The options considered and why they were not taken._
<!-- /ekos:manual -->

## Rationale

<!-- ekos:manual id="adr-009-rationale" -->
_Why this option: the forces that decided it._
<!-- /ekos:manual -->

## Consequences

Bronze keeps source values: restrict bronze to the pipeline's service identities.

## Evidence

| Column | Method |
|---|---|
| `ADEMPIERE.AD_ORGINFO.EMAIL` | hmac |
