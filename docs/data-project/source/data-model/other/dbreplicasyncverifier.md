---
title: "DBREPLICASYNCVERIFIER"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.d8692b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# DBREPLICASYNCVERIFIER

Area [OTHER](../../../source/data-model/other/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `lastupdate` | timestamp without time zone |  |  |  |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

_None._

## How it changes

- updates: **no_updated_column**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| routine | `single_row_only_trigger_dbreplicasyncverifier` | write |  |  |
| routine | [forbid_multiple_rows_in_dbreplicasyncverifier](../../../source/logic/forbid_multiple_rows_in_dbreplicasyncverifier.md) | read |  |  |

## Schema history

2 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2017-08-03T18:55 | i6.1z | `create_table` |  |  |
| 2017-08-03T18:55 | i6.1z | `create_table` |  |  |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

## Notes

<!-- ekos:manual id="table.dbreplicasyncverifier.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
