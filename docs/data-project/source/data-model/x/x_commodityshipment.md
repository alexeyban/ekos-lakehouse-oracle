---
title: "X_COMMODITYSHIPMENT"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.083157
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# X_COMMODITYSHIPMENT

Area [X](../../../source/data-model/x/index.md) · class **unclassified** (proposed) · from DDL (postgres)

## Columns

14 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | type | required |
|---|---|---|
| `AD_Client_ID` | NUMERIC(10) | yes |
| `AD_Org_ID` | NUMERIC(10) | yes |
| `CountryOfManufacture` | VARCHAR(10) | yes |
| `Created` | TIMESTAMP | yes |
| `CreatedBy` | NUMERIC(10) | yes |
| `Description` | VARCHAR(255) |  |
| `ExportLicenseNum` | VARCHAR(30) |  |
| `HarmonizedCode` | VARCHAR(30) | yes |
| `IsActive` | CHAR(1) | yes |
| `M_Product_ID` | NUMERIC(10) |  |
| `Updated` | TIMESTAMP | yes |
| `UpdatedBy` | NUMERIC(10) | yes |
| `X_CommodityShipment_ID` | NUMERIC(10) | yes |
| `X_CommodityShipment_UU` | VARCHAR(36) |  |

key is given for 1 of 14 rows only: `X_CommodityShipment_ID` (PK).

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

4 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2013-03-18T14:13 | i1.0a-i1.0b | `rename_table` | IDEMPIERE-764 |
| 2013-03-18T14:13 | i1.0a-i1.0b | `rename_table` | IDEMPIERE-764 |
| 2012-12-21T18:41 | i1.0a-i1.0b | `create_table` | TICKET-1001758 |
| 2012-12-21T18:41 | i1.0a-i1.0b | `create_table` | TICKET-1001758 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.x_commodityshipment.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
