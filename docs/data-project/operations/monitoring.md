---
title: "Monitoring"
order: 83
ekos_generated: true
doc_id: OPS-MON
purpose: "What is monitored, the thresholds and where alerts go."
owner: "Platform Engineer"
status: generated
version: 2.00afa4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Monitoring

> **No run evidence collected yet.** Run `python -m lakehouse_docs collect` (see the docs tool README) and regenerate: this page then shows the latest reconciliation, test, quality and health results.

What is watched, when it counts as a problem and where it is reported.

| Signal | Threshold | Reported by |
|---|---|---|
| Load and build outcome per table and layer | any failed run | `lakehouse status`; the `health` asset after every run |
| Freshness | no successful load within `late-after-minutes` (default 120) | health state `late` |
| Reconciliation | any divergence, or a planted control missed | health state `failing` / `unverified` |
| Data tests | a failing test of severity `error`; a `warn` test is reported only | dbt in the run; health state `failing` |
| Source schema | a breaking change | health state `schema_pending` and a proposal branch |
| Dashboards | a chart over a table that is not healthy | `lakehouse dashboards status`; the certification in Superset |

## Where alerts go

A change of health state is posted to the webhook whose URL the variable named by `alert-webhook-env` holds; metrics go to the OpenTelemetry endpoint `otlp-endpoint` when it is set.

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="monitoring-recipients" -->
<!-- Who receives each alert, on which channel, and the on-call hours. -->
<!-- /ekos:manual -->
