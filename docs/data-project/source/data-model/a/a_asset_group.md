---
title: "A_ASSET_GROUP"
order: 9
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.9f4cc1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# A_ASSET_GROUP

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset_Group`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `a_asset_group_id` | numeric(10,0) | PK | yes | Asset Group |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `isowned` | character(1) |  | yes | Owned |  |  |  |
| `isdepreciated` | character(1) |  | yes | Depreciate |  |  |  |
| `isoneassetperuom` | character(1) |  | yes | One Asset Per UOM |  |  |  |
| `iscreateasactive` | character(1) |  | yes | Create As Active |  |  |  |
| `istrackissues` | character(1) |  | yes | Track Issues |  |  |  |
| `a_asset_group_uu` | character varying(36) |  |  | A_Asset_Group_UU |  |  |  |
| `a_asset_class_id` | numeric(10,0) |  |  | Asset class | [A_ASSET_CLASS](../../../source/data-model/a/a_asset_class.md) |  |  |
| `isdefault` | character(1) |  | yes | Default |  |  |  |
| `a_asset_type_id` | numeric(10,0) |  |  | Asset Type | [A_ASSET_TYPE](../../../source/data-model/a/a_asset_type.md) |  |  |
| `isfixedasset` | character(1) |  |  | Is Fixed Asset |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.a_asset_group.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
