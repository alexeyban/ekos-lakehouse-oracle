---
title: "AD_USERDEF_THEME"
order: 221
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.c6c9af
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_USERDEF_THEME

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_UserDef_Theme`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_role_id` | numeric(10,0) |  |  | Role | [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `ad_userdef_theme_id` | numeric(10,0) | PK | yes | Theme Customization |  |  |  |
| `ad_userdef_theme_uu` | character varying(36) |  |  | AD_UserDef_Theme_UU |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `theme` | character varying(60) |  | yes | Theme |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `stylesheet` | character varying(512) |  |  | Stylesheet |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_userdef_theme.ad_userdef_theme_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_userdef_theme.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_userdef_theme.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | ad_userdef_theme.ad_role_id → ad_role.ad_role_id | CASCADE |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_userdef_theme.ad_user_id → ad_user.ad_user_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_USERDEF_THEME_DETAIL](../../../source/data-model/ad/ad_userdef_theme_detail.md) | ad_userdef_theme_detail.AD_UserDef_Theme_ID → ad_userdef_theme.ad_userdef_theme_id |  |
| [AD_USERDEF_THEME_DETAIL](../../../source/data-model/ad/ad_userdef_theme_detail.md) | ad_userdef_theme_detail.ad_userdef_theme_id → ad_userdef_theme.ad_userdef_theme_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_USERDEF_THEME : ""
  AD_ORG ||--o{ AD_USERDEF_THEME : ""
  AD_ROLE ||--o{ AD_USERDEF_THEME : ""
  AD_USER ||--o{ AD_USERDEF_THEME : ""
  AD_USERDEF_THEME ||--o{ AD_USERDEF_THEME_DETAIL : ""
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

24 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-11-25T15:14 | iD12 | `create_index` |  | IDEMPIERE-6293 |
| 2024-11-25T15:14 | iD12 | `create_index` |  | IDEMPIERE-6293 |
| 2024-11-12T11:04 | iD12 | `create_table` |  | IDEMPIERE-6293 |
| 2024-11-12T11:04 | iD12 | `modify_column` | AD_Role_ID | IDEMPIERE-6293 |
| 2024-11-12T11:04 | iD12 | `add_constraint` |  | IDEMPIERE-6293 |
| 2024-11-12T11:04 | iD12 | `add_column` | Stylesheet | IDEMPIERE-6293 |
| 2024-11-12T11:04 | iD12 | `add_constraint` |  | IDEMPIERE-6293 |
| 2024-11-12T11:04 | iD12 | `add_column` | Stylesheet | IDEMPIERE-6293 |
| 2024-11-12T11:04 | iD12 | `add_constraint` |  | IDEMPIERE-6293 |
| 2024-11-12T11:04 | iD12 | `modify_column` | Stylesheet | IDEMPIERE-6293 |
| 2024-11-12T11:04 | iD12 | `add_constraint` |  | IDEMPIERE-6293 |
| 2024-11-12T11:04 | iD12 | `add_constraint` |  | IDEMPIERE-6293 |
| 2024-11-12T11:04 | iD12 | `add_constraint` |  | IDEMPIERE-6293 |
| 2024-11-12T11:04 | iD12 | `modify_column` | AD_User_ID | IDEMPIERE-6293 |
| 2024-11-12T11:04 | iD12 | `create_table` |  | IDEMPIERE-6293 |

## Notes

<!-- ekos:manual id="table.ad_userdef_theme.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
