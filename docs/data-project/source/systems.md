---
title: "Source systems"
order: 9
ekos_generated: true
doc_id: DA-SRC
purpose: "Every source system with its technology, data, connection, refresh, volume and limitations."
owner: "Data Architect"
status: generated
version: 2.0d9bfb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Source systems

Every system data comes from. Volume is counted from the recorded runs (rows only); the class is the highest class of the system's columns (data classification). Engine limits of the source are on the source pages.

| System | Technology | Type | Data | Connection | Refresh | Volume | Format | Class | Known limitations |
|---|---|---|---|---|---|---|---|---|---|
| PostgreSQL | oracle | database | `ADEMPIERE` (849 tables) | JDBC through the Trino catalog `idempiere` | `0 * * * *` (134 full, 715 incremental) | — | relational tables | Restricted | 1 table(s) refused (no faithful landing); 5704 column(s) land with a lossy type |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="source-systems-owner" -->
<!-- Per system: owner, contact, availability window, maintenance windows. -->
<!-- /ekos:manual -->
