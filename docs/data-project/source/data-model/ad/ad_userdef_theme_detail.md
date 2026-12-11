---
title: "AD_USERDEF_THEME_DETAIL"
order: 222
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.f50d3c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_USERDEF_THEME_DETAIL

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_UserDef_Theme_Detail`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_userdef_theme_detail_id` | numeric(10,0) | PK | yes | Theme Customization Detail |  |  |  |
| `ad_userdef_theme_detail_uu` | character varying(36) |  |  | AD_UserDef_Theme_Detail_UU |  |  |  |
| `ad_userdef_theme_id` | numeric(10,0) |  | yes | Theme Customization | [AD_USERDEF_THEME](../../../source/data-model/ad/ad_userdef_theme.md) |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `currentvalue` | character varying(255) |  | yes | Current Value |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `newvalue` | character varying(255) |  | yes | New Value |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_userdef_theme_detail.ad_userdef_theme_detail_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_userdef_theme_detail.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_userdef_theme_detail.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_userdef_theme_detail.createdby → ad_user.ad_user_id | NO ACTION |
| [AD_USERDEF_THEME](../../../source/data-model/ad/ad_userdef_theme.md) | ad_userdef_theme_detail.AD_UserDef_Theme_ID → ad_userdef_theme.ad_userdef_theme_id |  |
| [AD_USERDEF_THEME](../../../source/data-model/ad/ad_userdef_theme.md) | ad_userdef_theme_detail.ad_userdef_theme_id → ad_userdef_theme.ad_userdef_theme_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_USERDEF_THEME_DETAIL : ""
  AD_ORG ||--o{ AD_USERDEF_THEME_DETAIL : ""
  AD_USER ||--o{ AD_USERDEF_THEME_DETAIL : ""
  AD_USERDEF_THEME ||--o{ AD_USERDEF_THEME_DETAIL : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

16 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-11-12T11:04 | iD12 | `add_constraint` |  | IDEMPIERE-6293 |
| 2024-11-12T11:04 | iD12 | `add_constraint` |  | IDEMPIERE-6293 |
| 2024-11-12T11:04 | iD12 | `add_constraint` |  | IDEMPIERE-6293 |
| 2024-11-12T11:04 | iD12 | `add_constraint` |  | IDEMPIERE-6293 |
| 2024-11-12T11:04 | iD12 | `modify_column` | NewValue | IDEMPIERE-6293 |
| 2024-11-12T11:04 | iD12 | `add_constraint` |  | IDEMPIERE-6293 |
| 2024-11-12T11:04 | iD12 | `add_constraint` |  | IDEMPIERE-6293 |
| 2024-11-12T11:04 | iD12 | `add_constraint` |  | IDEMPIERE-6293 |
| 2024-11-12T11:04 | iD12 | `add_constraint` |  | IDEMPIERE-6293 |
| 2024-11-12T11:04 | iD12 | `create_table` |  | IDEMPIERE-6293 |
| 2024-11-12T11:04 | iD12 | `modify_column` | NewValue | IDEMPIERE-6293 |
| 2024-11-12T11:04 | iD12 | `modify_column` | NewValue | IDEMPIERE-6293 |
| 2024-11-12T11:04 | iD12 | `modify_column` | NewValue | IDEMPIERE-6293 |
| 2024-11-12T11:04 | iD12 | `add_constraint` |  | IDEMPIERE-6293 |
| 2024-11-12T11:04 | iD12 | `add_constraint` |  | IDEMPIERE-6293 |

## Notes

<!-- ekos:manual id="table.ad_userdef_theme_detail.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
