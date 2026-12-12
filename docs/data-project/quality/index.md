---
title: "Data quality & reconciliation"
order: 60
ekos_generated: true
doc_id: DQ-RULES
purpose: "Every rule with id, dimension, threshold, severity, kind and last result."
owner: "Data Steward"
status: generated
version: 2.cfacd9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Data quality & reconciliation

> **No run evidence collected yet.** Run `python -m lakehouse_docs collect` (see the docs tool README) and regenerate: this page then shows the latest reconciliation, test, quality and health results.

| Area | Result |  | Notes |
|---|---|---|---|
| [dbt data tests](../quality/data-tests.md) | 15417 defined, no run results | — |  |

Every rule with its id, dimension, threshold and severity: [Data quality rules](../quality/data-quality-rules.md).

## What is checked, and how

| Check | Layer | How |
|---|---|---|
| Reconciliation | source → bronze | row counts, then bucketed canonical checksums (V1–V3), with a planted one-row control that must be detected |
| Key uniqueness / not-null / relationships / accepted values | silver | dbt tests generated from source constraints, each naming its evidence |
| Grain uniqueness, measure reconciliation | gold | dbt tests generated with the mart |
| Lineage, test & doc coverage, drift, lint | code | `lakehouse check --lint` |
| Freshness, failures, unverified runs, schema pending | all | `lakehouse status` from run facts |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="quality-signoff" -->
<!-- UAT / reconciliation sign-off: who verified, when, against which evidence run. -->
<!-- /ekos:manual -->
