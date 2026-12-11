---
title: "X_SHIPPERLABELS"
order: 6
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.8fed2f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# X_SHIPPERLABELS

Area [X](../../../source/data-model/x/index.md) · class **unclassified** (proposed) · from DDL (postgres)

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `AD_Client_ID` | NUMERIC(10) |  | yes |  |  |  |  |
| `AD_Org_ID` | NUMERIC(10) |  | yes |  |  |  |  |
| `Created` | TIMESTAMP |  | yes |  |  |  |  |
| `CreatedBy` | NUMERIC(10) |  | yes |  |  |  |  |
| `Description` | VARCHAR(255) |  |  |  |  |  |  |
| `Height` | NUMERIC |  |  |  |  |  |  |
| `IsActive` | CHAR(1) |  | yes |  |  |  |  |
| `IsDefault` | CHAR(1) |  | yes |  |  |  |  |
| `LabelPrintMethod` | CHAR(1) |  |  |  |  |  |  |
| `Name` | VARCHAR(60) |  | yes |  |  |  |  |
| `Updated` | TIMESTAMP |  | yes |  |  |  |  |
| `UpdatedBy` | NUMERIC(10) |  | yes |  |  |  |  |
| `Value` | VARCHAR(40) |  | yes |  |  |  |  |
| `Width` | NUMERIC |  |  |  |  |  |  |
| `X_Shipper_ID` | NUMERIC(10) |  | yes |  |  |  |  |
| `X_ShipperLabels_ID` | NUMERIC(10) | PK | yes |  |  |  |  |
| `X_ShipperLabels_UU` | VARCHAR(36) |  |  |  |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
|  | `IsActive IN ('Y', 'N')` |
|  | `IsDefault IN ('Y', 'N')` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

_None._

## Schema history

6 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2013-03-18T16:36 | i1.0a-i1.0b | `rename_table` |  | IDEMPIERE-764 |
| 2013-03-18T16:36 | i1.0a-i1.0b | `rename_table` |  | IDEMPIERE-764 |
| 2012-12-21T18:41 | i1.0a-i1.0b | `add_constraint` |  | TICKET-1001758 |
| 2012-12-21T18:41 | i1.0a-i1.0b | `add_constraint` |  | TICKET-1001758 |
| 2012-12-21T18:41 | i1.0a-i1.0b | `create_table` |  | TICKET-1001758 |
| 2012-12-21T18:41 | i1.0a-i1.0b | `create_table` |  | TICKET-1001758 |

## Notes

<!-- ekos:manual id="table.x_shipperlabels.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
