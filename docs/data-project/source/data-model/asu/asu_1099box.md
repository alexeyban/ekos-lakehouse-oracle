---
title: "ASU_1099BOX"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.4af7f9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ASU_1099BOX

Area [ASU](../../../source/data-model/asu/index.md) · class **unclassified** (proposed) · from DDL (postgres)

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `AD_Client_ID` | NUMERIC(10) |  | yes |  |  |  |  |
| `AD_Org_ID` | NUMERIC(10) |  | yes |  |  |  |  |
| `ASU_1099Box_ID` | NUMERIC(10) | PK | yes |  |  |  |  |
| `ASU_1099Box_UU` | VARCHAR(36) |  |  |  |  |  |  |
| `Bucket` | NUMERIC(10) |  | yes |  |  |  |  |
| `Created` | TIMESTAMP |  | yes |  |  |  |  |
| `CreatedBy` | NUMERIC(10) |  | yes |  |  |  |  |
| `Description` | VARCHAR(255) |  |  |  |  |  |  |
| `Help` | VARCHAR(2000) |  |  |  |  |  |  |
| `IsActive` | CHAR(1) |  | yes |  |  |  |  |
| `Name` | VARCHAR(60) |  | yes |  |  |  |  |
| `Updated` | TIMESTAMP |  | yes |  |  |  |  |
| `UpdatedBy` | NUMERIC(10) |  | yes |  |  |  |  |
| `Value` | VARCHAR(40) |  | yes |  |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
|  | `IsActive IN ('Y', 'N')` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

_None._

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| routine | [asu_get1099bucket](../../../source/logic/asu_get1099bucket.md) | read |  |  |

## Schema history

4 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2013-03-18T13:30 | i1.0a-i1.0b | `rename_table` |  | IDEMPIERE-764 |
| 2013-03-18T13:30 | i1.0a-i1.0b | `rename_table` |  | IDEMPIERE-764 |
| 2013-03-04T16:19 | i1.0a-i1.0b | `create_table` |  | TICKET-1001763 |
| 2013-03-04T16:19 | i1.0a-i1.0b | `create_table` |  | TICKET-1001763 |

## Notes

<!-- ekos:manual id="table.asu_1099box.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
