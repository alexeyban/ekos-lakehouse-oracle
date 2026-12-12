---
title: "AD_USERDEF_THEME_DETAIL"
order: 222
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.d68ee2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_USERDEF_THEME_DETAIL

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_UserDef_Theme_Detail`, access level 6 - System - Client.

## Columns

12 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes | Organizational entity within tenant |
| `ad_userdef_theme_detail_id` | Theme Customization Detail | numeric(10,0) | PK | yes | Theme Customization Detail |
| `ad_userdef_theme_detail_uu` | AD_UserDef_Theme_Detail_UU | character varying(36) |  |  | AD_UserDef_Theme_Detail_UU; default `NULL::character varying` |
| `ad_userdef_theme_id` | Theme Customization | numeric(10,0) | → [AD_USERDEF_THEME](../../../source/data-model/ad/ad_userdef_theme.md) | yes | Theme Customization |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created |
| `createdby` | Created By | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes | User who created this records |
| `currentvalue` | Current Value | character varying(255) |  | yes | Current Value |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `newvalue` | New Value | character varying(255) |  | yes | New field value; default `NULL::character varying` |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |

values is given for 1 of 12 rows only: `isactive` (`Y` yes, `N` no).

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

release: iD12 (all 15 rows).

tickets: IDEMPIERE-6293 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2024-11-12T11:04 | `add_constraint` |  |
| 2024-11-12T11:04 | `add_constraint` |  |
| 2024-11-12T11:04 | `add_constraint` |  |
| 2024-11-12T11:04 | `add_constraint` |  |
| 2024-11-12T11:04 | `modify_column` | NewValue |
| 2024-11-12T11:04 | `add_constraint` |  |
| 2024-11-12T11:04 | `add_constraint` |  |
| 2024-11-12T11:04 | `add_constraint` |  |
| 2024-11-12T11:04 | `add_constraint` |  |
| 2024-11-12T11:04 | `create_table` |  |
| 2024-11-12T11:04 | `modify_column` | NewValue |
| 2024-11-12T11:04 | `modify_column` | NewValue |
| 2024-11-12T11:04 | `modify_column` | NewValue |
| 2024-11-12T11:04 | `add_constraint` |  |
| 2024-11-12T11:04 | `add_constraint` |  |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_userdef_theme_detail.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
