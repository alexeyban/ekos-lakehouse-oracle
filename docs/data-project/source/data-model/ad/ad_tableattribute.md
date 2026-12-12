---
title: "AD_TABLEATTRIBUTE"
order: 179
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.08d4db
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_TABLEATTRIBUTE

Area [AD](../../../source/data-model/ad/index.md) · class **unclassified** (proposed) · from DDL (postgres)

Application model: `org.compiere.model.X_AD_TableAttribute`, access level 6 - System - Client.

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | notes |
|---|---|---|---|---|
| `AD_Client_ID` | Tenant | NUMERIC(10) |  | Tenant for this installation. |
| `AD_Org_ID` | Organization | NUMERIC(10) |  | Organizational entity within tenant |
| `AD_Table_ID` | Table | NUMERIC(10) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) (code) | Database Table information |
| `AD_TableAttribute_ID` | AD_TableAttribute_ID | NUMERIC(10) | PK | AD_TableAttribute_ID |
| `AD_TableAttribute_UU` | AD_TableAttribute_UU | VARCHAR(36) |  | AD_TableAttribute_UU |
| `Created` | Created | TIMESTAMP |  | Date this record was created |
| `CreatedBy` | Created By | NUMERIC(10) |  | User who created this records |
| `IsActive` | Active | CHAR(1) |  | The record is active in the system |
| `M_Attribute_ID` | Attribute | NUMERIC(10) | → [M_ATTRIBUTE](../../../source/data-model/m/m_attribute.md) (code) | Product Attribute |
| `M_AttributeValue_ID` | Attribute Value | NUMERIC(10) | → [M_ATTRIBUTEVALUE](../../../source/data-model/m/m_attributevalue.md) (code) | Product Attribute Value |
| `Record_ID` | Record ID | NUMERIC(10) |  | Direct internal record ID |
| `Updated` | Updated | TIMESTAMP |  | Date this record was updated |
| `UpdatedBy` | Updated By | NUMERIC(10) |  | User who updated this records |
| `Value` | Search Key | VARCHAR(40) |  | Search key for the record in the format required - must be unique |
| `ValueDate` | Value Date | TIMESTAMP |  | Value Date |
| `ValueNumber` | Value | NUMERIC |  | Numeric Value |

required is given for 1 of 16 rows only: `AD_TableAttribute_ID` (yes).

values is given for 1 of 16 rows only: `IsActive` (`Y` yes, `N` no).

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

## Schema history

12 change(s); the latest:

release: iD13 (all 12 rows).

tickets: IDEMPIERE-4224 (all 12 rows).

| applied | operation | column |
|---|---|---|
| 2024-07-23T16:30 | `create_table` |  |
| 2024-07-23T16:30 | `modify_column` | Value |
| 2024-07-23T16:30 | `add_constraint` |  |
| 2024-07-23T16:30 | `add_constraint` |  |
| 2024-07-23T16:30 | `add_constraint` |  |
| 2024-07-23T16:30 | `add_constraint` |  |
| 2024-07-23T16:30 | `create_table` |  |
| 2024-07-23T16:30 | `add_constraint` |  |
| 2024-07-23T16:30 | `modify_column` | Value |
| 2024-07-23T16:30 | `add_constraint` |  |
| 2024-07-23T16:30 | `add_constraint` |  |
| 2024-07-23T16:30 | `add_constraint` |  |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_table_missing` | `database_table` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_tableattribute.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
