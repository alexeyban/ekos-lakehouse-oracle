---
title: "C_COSTCENTER"
order: 62
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.f0c5de
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_COSTCENTER

Area [C](../../../source/data-model/c/index.md) · class **unclassified** (proposed) · from DDL (postgres)

Application model: `org.compiere.model.X_C_CostCenter`, access level 3 - Client - Org.

## Columns

8 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `C_CostCenter_ID` | Cost Center | NUMERIC(10) | PK | yes |  | Cost Center |
| `C_CostCenter_UU` | Cost Center UU | VARCHAR(36) |  |  |  | Cost Center UU |
| `Created` | Created | TIMESTAMP |  |  |  | Date this record was created |
| `CreatedBy` | Created By | NUMERIC(10) |  |  |  | User who created this records |
| `IsActive` | Active | CHAR(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `Name` | Name | VARCHAR(60) |  |  |  | Alphanumeric identifier of the entity |
| `Updated` | Updated | TIMESTAMP |  |  |  | Date this record was updated |
| `UpdatedBy` | Updated By | NUMERIC(10) |  |  |  | User who updated this records |

## Check constraints

| name | expression |
|---|---|
|  | `IsActive IN ('Y', 'N')` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

_None._

## Schema history

12 change(s); the latest:

release: iD13 (all 12 rows).

tickets: IDEMPIERE-5598 (all 12 rows).

| applied | operation | column |
|---|---|---|
| 2024-05-14T13:59 | `create_table` |  |
| 2024-05-14T13:59 | `modify_column` | Value |
| 2024-05-14T13:59 | `add_column` | AD_Org_ID |
| 2024-05-14T13:59 | `add_column` | AD_Org_ID |
| 2024-05-14T13:59 | `add_column` | Value |
| 2024-05-14T13:59 | `add_column` | AD_Client_ID |
| 2024-05-14T13:59 | `add_column` | AD_Client_ID |
| 2024-05-14T13:59 | `modify_column` | Value |
| 2024-05-14T13:59 | `modify_column` | Value |
| 2024-05-14T13:59 | `create_table` |  |
| 2024-05-14T13:59 | `add_column` | Value |
| 2024-05-14T13:59 | `modify_column` | Value |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_table_missing` | `database_table` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_costcenter.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
