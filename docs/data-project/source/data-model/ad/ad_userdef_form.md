---
title: "AD_USERDEF_FORM"
order: 214
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.56ef04
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_USERDEF_FORM

Area [AD](../../../source/data-model/ad/index.md) · class **unclassified** (proposed) · from DDL (postgres)

Application model: `org.compiere.model.X_AD_UserDef_Form`, access level 6 - System - Client.

## Columns

17 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `AD_Client_ID` | Tenant | NUMERIC(10) |  | yes | Tenant for this installation. |
| `AD_Form_ID` | Special Form | NUMERIC(10) | → [AD_FORM](../../../source/data-model/ad/ad_form.md) (code) | yes | Special Form |
| `AD_Language` | Language | VARCHAR(6) |  |  | Language for this entity |
| `AD_Org_ID` | Organization | NUMERIC(10) |  | yes | Organizational entity within tenant |
| `AD_Role_ID` | Role | NUMERIC(10) | → [AD_ROLE](../../../source/data-model/ad/ad_role.md) (code) |  | Responsibility Role |
| `AD_User_ID` | User/Contact | NUMERIC(10) | → [AD_USER](../../../source/data-model/ad/ad_user.md) (code) | yes | User within the system - Internal or Business Partner Contact |
| `AD_UserDef_Form_ID` | User defined Form | NUMERIC(10) | PK | yes | User defined Form |
| `AD_UserDef_Form_UU` | AD_UserDef_Form_UU | UUID |  |  | AD_UserDef_Form_UU |
| `Created` | Created | TIMESTAMP |  | yes | Date this record was created |
| `CreatedBy` | Created By | NUMERIC(10) |  | yes | User who created this records |
| `Description` | Description | VARCHAR(255) |  |  | Optional short description of the record |
| `Help` | Comment/Help | VARCHAR(2000) |  |  | Comment or Hint |
| `ImageURL` | Image URL | VARCHAR(120) |  |  | URL of  image |
| `IsActive` | Active | CHAR(1) |  | yes | The record is active in the system |
| `Name` | Name | VARCHAR(60) |  | yes | Alphanumeric identifier of the entity |
| `Updated` | Updated | TIMESTAMP |  | yes | Date this record was updated |
| `UpdatedBy` | Updated By | NUMERIC(10) |  | yes | User who updated this records |

values is given for 1 of 17 rows only: `IsActive` (`Y` yes, `N` no).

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

28 change(s); the latest:

release: iD13 (all 15 rows).

tickets: IDEMPIERE-6893 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2026-03-06T16:58 | `add_constraint` |  |
| 2026-03-06T16:58 | `add_constraint` |  |
| 2026-03-06T16:58 | `add_constraint` |  |
| 2026-03-06T16:58 | `add_constraint` |  |
| 2026-03-06T16:58 | `add_constraint` |  |
| 2026-03-06T16:58 | `modify_column` | Name |
| 2026-03-06T16:58 | `modify_column` | AD_User_ID |
| 2026-03-06T16:58 | `create_index` |  |
| 2026-03-06T16:58 | `add_constraint` |  |
| 2026-03-06T16:58 | `create_table` |  |
| 2026-03-06T16:58 | `add_constraint` |  |
| 2026-03-06T16:58 | `modify_column` | Name |
| 2026-03-06T16:58 | `create_index` |  |
| 2026-03-06T16:58 | `create_table` |  |
| 2026-03-06T16:58 | `add_constraint` |  |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_table_missing` | `database_table` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_userdef_form.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
