---
title: "A_ASSET_GROUP"
order: 9
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.82bcbb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# A_ASSET_GROUP

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset_Group`, access level 3 - Client - Org.

## Columns

21 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `a_asset_group_id` | Asset Group | numeric(10,0) | PK | yes |  | Group of Assets |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `isowned` | Owned | character(1) |  | yes | `Y` yes, `N` no | The asset is owned by the organization; default `'Y'::bpchar` |
| `isdepreciated` | Depreciate | character(1) |  | yes | `Y` yes, `N` no | The asset will be depreciated; default `'Y'::bpchar` |
| `isoneassetperuom` | One Asset Per UOM | character(1) |  | yes | `Y` yes, `N` no | Create one asset per UOM; default `'N'::bpchar` |
| `iscreateasactive` | Create As Active | character(1) |  | yes | `Y` yes, `N` no | Create Asset and activate it; default `'Y'::bpchar` |
| `istrackissues` | Track Issues | character(1) |  | yes | `Y` yes, `N` no | Enable tracking issues for this asset; default `'N'::bpchar` |
| `a_asset_group_uu` | A_Asset_Group_UU | character varying(36) |  |  |  | A_Asset_Group_UU; default `NULL::character varying` |
| `a_asset_class_id` | Asset class | numeric(10,0) | → [A_ASSET_CLASS](../../../source/data-model/a/a_asset_class.md) |  |  | Asset class; default `NULL::numeric` |
| `isdefault` | Default | character(1) |  | yes | `Y` yes, `N` no | Default value; default `'N'::bpchar` |
| `a_asset_type_id` | Asset Type | numeric(10,0) | → [A_ASSET_TYPE](../../../source/data-model/a/a_asset_type.md) |  |  | Asset Type |
| `isfixedasset` | Is Fixed Asset | character(1) |  |  | `Y` yes, `N` no | Is Fixed Asset; default `'Y'::bpchar` |

## Check constraints

| name | expression |
|---|---|
| `a_asset_group.a_asset_group_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_group.a_asset_group_isdefault_check` | `isdefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_group.a_asset_group_isfixedasset_check` | `isfixedasset = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_group.a_asset_group_isowned_check` | `isowned = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [A_ASSET_CLASS](../../../source/data-model/a/a_asset_class.md) | a_asset_group.a_asset_class_id → a_asset_class.a_asset_class_id | NO ACTION |
| [A_ASSET_TYPE](../../../source/data-model/a/a_asset_type.md) | a_asset_group.a_asset_type_id → a_asset_type.a_asset_type_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_asset.a_asset_group_id → a_asset_group.a_asset_group_id | NO ACTION |
| [A_ASSET_GROUP_ACCT](../../../source/data-model/a/a_asset_group_acct.md) | a_asset_group_acct.a_asset_group_id → a_asset_group.a_asset_group_id | CASCADE |
| [A_ASSET_GROUP_TRL](../../../source/data-model/a/a_asset_group_trl.md) | a_asset_group_trl.a_asset_group_id → a_asset_group.a_asset_group_id | CASCADE |
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | c_invoiceline.a_asset_group_id → a_asset_group.a_asset_group_id | NO ACTION |
| [GL_JOURNALLINE](../../../source/data-model/gl/gl_journalline.md) | gl_journalline.a_asset_group_id → a_asset_group.a_asset_group_id | NO ACTION |
| `I_ASSET` | i_asset.a_asset_group_id → a_asset_group.a_asset_group_id | NO ACTION |
| `I_FIXEDASSET` | i_fixedasset.a_asset_group_id → a_asset_group.a_asset_group_id | NO ACTION |
| [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) | m_product_category.a_asset_group_id → a_asset_group.a_asset_group_id | NO ACTION |

```mermaid
erDiagram
  A_ASSET_CLASS ||--o{ A_ASSET_GROUP : ""
  A_ASSET_GROUP ||--o{ A_ASSET : ""
  A_ASSET_GROUP ||--o{ A_ASSET_GROUP_ACCT : ""
  A_ASSET_GROUP ||--o{ A_ASSET_GROUP_TRL : ""
  A_ASSET_GROUP ||--o{ C_INVOICELINE : ""
  A_ASSET_GROUP ||--o{ GL_JOURNALLINE : ""
  A_ASSET_GROUP ||--o{ I_ASSET : ""
  A_ASSET_GROUP ||--o{ I_FIXEDASSET : ""
  A_ASSET_GROUP ||--o{ M_PRODUCT_CATEGORY : ""
  A_ASSET_TYPE ||--o{ A_ASSET_GROUP : ""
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

20 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HELP | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_ASSET_GROUP_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.a_asset_group.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
