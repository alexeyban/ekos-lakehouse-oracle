---
title: "AD_TABLEATTRIBUTESET"
order: 180
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.d92e8a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_TABLEATTRIBUTESET

Area [AD](../../../source/data-model/ad/index.md) · class **unclassified** (proposed) · from DDL (postgres)

Application model: `org.compiere.model.X_AD_TableAttributeSet`, access level 4 - System.

## Columns

11 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `AD_Client_ID` | Tenant | NUMERIC(10) |  | yes | Tenant for this installation. |
| `AD_Org_ID` | Organization | NUMERIC(10) |  | yes | Organizational entity within tenant |
| `AD_Table_ID` | Table | NUMERIC(10) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) (code) | yes | Database Table information |
| `AD_TableAttributeSet_ID` | Table Attribute Set | NUMERIC(10) | PK | yes | Table Attribute Set |
| `AD_TableAttributeSet_UU` | AD_TableAttributeSet_UU | VARCHAR(36) |  |  | AD_TableAttributeSet_UU |
| `Created` | Created | TIMESTAMP |  | yes | Date this record was created |
| `CreatedBy` | Created By | NUMERIC(10) |  | yes | User who created this records |
| `IsActive` | Active | CHAR(1) |  | yes | The record is active in the system |
| `M_AttributeSet_ID` | Attribute Set | NUMERIC(10) | → [M_ATTRIBUTESET](../../../source/data-model/m/m_attributeset.md) (code) | yes | Product Attribute Set |
| `Updated` | Updated | TIMESTAMP |  | yes | Date this record was updated |
| `UpdatedBy` | Updated By | NUMERIC(10) |  | yes | User who updated this records |

values is given for 1 of 11 rows only: `IsActive` (`Y` yes, `N` no).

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
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.pipo.handlers` | read |  |  |

## Schema history

16 change(s); the latest:

release: iD13 (all 15 rows).

tickets: IDEMPIERE-4224 (all 15 rows).

| applied | operation |
|---|---|
| 2024-07-23T16:30 | `create_index` |
| 2024-07-23T16:30 | `add_constraint` |
| 2024-07-23T16:30 | `add_constraint` |
| 2024-07-23T16:30 | `add_constraint` |
| 2024-07-23T16:30 | `add_constraint` |
| 2024-07-23T16:30 | `create_index` |
| 2024-07-23T16:30 | `add_constraint` |
| 2024-07-23T16:30 | `add_constraint` |
| 2024-07-23T16:30 | `add_constraint` |
| 2024-07-23T16:30 | `add_constraint` |
| 2024-07-23T16:30 | `add_constraint` |
| 2024-07-23T16:30 | `add_constraint` |
| 2024-07-23T16:30 | `add_constraint` |
| 2024-07-23T16:30 | `add_constraint` |
| 2024-07-23T16:30 | `create_table` |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_table_missing` | `database_table` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_tableattributeset.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
