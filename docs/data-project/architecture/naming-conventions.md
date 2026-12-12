---
title: "Naming conventions"
order: 25
ekos_generated: true
doc_id: REF-NAMING
purpose: "The conventions the generators apply and the objects that break them."
owner: "Data Architect"
status: generated
version: 2.aed73a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Naming conventions

The conventions the generators apply, then every object that breaks one.

| Object | Convention | Applied by |
|---|---|---|
| Bronze namespace | `bronze_idem_<source schema>` | namespace-prefix in the plan |
| Bronze table | the source table's name | bronze loader |
| Bronze row metadata | `_ekos_loaded_at`, `_ekos_run_id`, `_ekos_source_lsn`, `_ekos_op` | bronze loader |
| Silver model | `<source schema>__<table>` | silver generator |
| Gold model | `gold__<mart>` | gold generator |
| Snapshot | `<silver model>_history` | silver generator |
| Column | lower-case snake case, the source's name | generators |

## Objects that break a convention

| Object | Convention | How |
|---|---|---|
| 16920 columns, e.g. `ADEMPIERE__AD_ALERT.AD_ALERT_ID`, `ADEMPIERE__AD_ALERT.AD_CLIENT_ID`, `ADEMPIERE__AD_ALERT.AD_ORG_ID` | column | not lower-case snake case |
| `ADEMPIERE__CREATE_JAVA_LOB_TABLE_7c31827c` | silver model | no source table named `<schema>__<table>` |
| `ADEMPIERE__JAVA_CLASS_MD5_TABLE_e0ebfb63` | silver model | no source table named `<schema>__<table>` |
