---
title: "AD_TABLEVALRULE"
order: 183
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.9b877a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_TABLEVALRULE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_TableValRule`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `ad_tablevalrule_uu` | character varying(36) |  |  | AD_TableValRule_UU |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `ad_table_id` | numeric(10,0) |  | yes | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `code` | character varying(4000) |  | yes | Validation code |  |  |  |
| `ad_role_id` | numeric(10,0) |  |  | Role | [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-01-25T15:53 | iD11 | `add_constraint` |  | IDEMPIERE-6013 |
| 2024-01-25T15:53 | iD11 | `add_column` | AD_Role_ID | IDEMPIERE-6013 |
| 2024-01-25T15:53 | iD11 | `add_constraint` |  | IDEMPIERE-6013 |
| 2024-01-25T15:53 | iD11 | `add_constraint` |  | IDEMPIERE-6013 |
| 2024-01-25T15:53 | iD11 | `add_constraint` |  | IDEMPIERE-6013 |
| 2024-01-25T15:53 | iD11 | `add_column` | AD_Role_ID | IDEMPIERE-6013 |
| 2024-01-25T15:53 | iD11 | `add_column` | AD_TableValRule_UU | IDEMPIERE-6013 |
| 2024-01-25T15:53 | iD11 | `add_column` | AD_Table_ID | IDEMPIERE-6013 |
| 2024-01-25T15:53 | iD11 | `add_constraint` |  | IDEMPIERE-6013 |
| 2024-01-25T15:53 | iD11 | `add_constraint` |  | IDEMPIERE-6013 |
| 2024-01-25T15:53 | iD11 | `create_table` |  | IDEMPIERE-6013 |
| 2024-01-25T15:53 | iD11 | `add_column` | IsActive | IDEMPIERE-6013 |
| 2024-01-25T15:53 | iD11 | `add_column` | AD_TableValRule_UU | IDEMPIERE-6013 |
| 2024-01-25T15:53 | iD11 | `add_constraint` |  | IDEMPIERE-6013 |
| 2024-01-25T15:53 | iD11 | `add_column` | CreatedBy | IDEMPIERE-6013 |

## Notes

<!-- ekos:manual id="table.ad_tablevalrule.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
