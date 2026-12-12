---
title: "X_ONLINETRXHISTORY"
order: 4
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.3962dd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# X_ONLINETRXHISTORY

Area [X](../../../source/data-model/x/index.md) · class **unclassified** (proposed) · from DDL (postgres)

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | type | required |
|---|---|---|
| `AD_Client_ID` | NUMERIC(10) | yes |
| `AD_Org_ID` | NUMERIC(10) | yes |
| `AD_Table_ID` | NUMERIC(10) | yes |
| `Created` | TIMESTAMP | yes |
| `CreatedBy` | NUMERIC(10) | yes |
| `IsActive` | CHAR(1) | yes |
| `IsError` | CHAR(1) | yes |
| `Record_ID` | NUMERIC(10) | yes |
| `TextMsg` | VARCHAR(2000) |  |
| `Updated` | TIMESTAMP | yes |
| `UpdatedBy` | NUMERIC(10) | yes |
| `X_OnlineTrxHistory_ID` | NUMERIC(10) | yes |
| `X_OnlineTrxHistory_UU` | VARCHAR(36) |  |

key is given for 1 of 13 rows only: `X_OnlineTrxHistory_ID` (PK).

## Check constraints

| name | expression |
|---|---|
|  | `IsActive IN ('Y', 'N')` |
|  | `IsError IN ('Y', 'N')` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

_None._

## Schema history

6 change(s); the latest:

release: i1.0a-i1.0b (all 6 rows).

| applied | operation | column | tickets |
|---|---|---|---|
| 2013-03-18T15:43 | `rename_table` |  | IDEMPIERE-764 |
| 2013-03-18T15:43 | `rename_table` |  | IDEMPIERE-764 |
| 2012-11-01T20:11 | `create_table` |  | IDEMPIERE-462 |
| 2012-11-01T20:11 | `create_table` |  | IDEMPIERE-462 |
| 2012-11-01T20:11 | `add_column` | Processed | IDEMPIERE-462 |
| 2012-11-01T20:11 | `add_column` | Processed | IDEMPIERE-462 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.x_onlinetrxhistory.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
