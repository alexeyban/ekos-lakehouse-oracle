---
title: "AD_TABLEVALRULE"
order: 183
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.b61b20
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_TABLEVALRULE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_TableValRule`, access level 6 - System - Client.

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `ad_tablevalrule_uu` | AD_TableValRule_UU | character varying(36) |  |  | AD_TableValRule_UU; default `NULL::character varying` |
| `description` | Description | character varying(255) |  |  | Optional short description of the record; default `NULL::character varying` |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) | yes | Database Table information |
| `code` | Validation code | character varying(4000) |  | yes | Validation Code |
| `ad_role_id` | Role | numeric(10,0) | → [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  | Responsibility Role; default `NULL::numeric` |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  | User within the system - Internal or Business Partner Contact; default `NULL::numeric` |

values is given for 1 of 13 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `ad_tablevalrule.ad_tablevalrule_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_tablevalrule.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_tablevalrule.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | ad_tablevalrule.ad_role_id → ad_role.ad_role_id | CASCADE |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_tablevalrule.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_tablevalrule.ad_user_id → ad_user.ad_user_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_TABLEVALRULE : ""
  AD_ORG ||--o{ AD_TABLEVALRULE : ""
  AD_ROLE ||--o{ AD_TABLEVALRULE : ""
  AD_TABLE ||--o{ AD_TABLEVALRULE : ""
  AD_USER ||--o{ AD_TABLEVALRULE : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

44 change(s); the latest:

release: iD11 (all 15 rows).

tickets: IDEMPIERE-6013 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2024-01-25T15:53 | `add_constraint` |  |
| 2024-01-25T15:53 | `add_column` | AD_Role_ID |
| 2024-01-25T15:53 | `add_constraint` |  |
| 2024-01-25T15:53 | `add_constraint` |  |
| 2024-01-25T15:53 | `add_constraint` |  |
| 2024-01-25T15:53 | `add_column` | AD_Role_ID |
| 2024-01-25T15:53 | `add_column` | AD_TableValRule_UU |
| 2024-01-25T15:53 | `add_column` | AD_Table_ID |
| 2024-01-25T15:53 | `add_constraint` |  |
| 2024-01-25T15:53 | `add_constraint` |  |
| 2024-01-25T15:53 | `create_table` |  |
| 2024-01-25T15:53 | `add_column` | IsActive |
| 2024-01-25T15:53 | `add_column` | AD_TableValRule_UU |
| 2024-01-25T15:53 | `add_constraint` |  |
| 2024-01-25T15:53 | `add_column` | CreatedBy |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_tablevalrule.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
