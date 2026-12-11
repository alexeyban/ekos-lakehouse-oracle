---
title: "A_ASSET_CLASS"
order: 6
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.60ebc0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# A_ASSET_CLASS

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset_Class`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `a_asset_class_id` | numeric(10,0) | PK | yes | Asset class |  |  |  |
| `description` | character varying(2000) |  |  | Description |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  |  | Organization |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `isactive` | character(1) |  |  | Active |  |  |  |
| `value` | character varying(40) |  | yes | Search Key |  |  |  |
| `name` | character varying(2000) |  | yes | Name |  |  |  |
| `a_life_period_min` | numeric(10,0) |  | yes | Life periods (min) |  |  |  |
| `a_life_period_max` | numeric(10,0) |  | yes | Life periods (max) |  |  |  |
| `a_value_2004` | character varying(40) |  |  | Value 2004 |  |  |  |
| `a_life_period_2004` | numeric(10,0) |  |  | Life Periods 2004 (min) |  |  |  |
| `mfx_grupa` | numeric(10,0) |  |  | Fixed Asset Group |  |  |  |
| `mfx_subgrupa` | numeric(10,0) |  |  | Fixed Asset Subgroup |  |  |  |
| `mfx_clasa` | numeric(10,0) |  |  | Fixed Asset Class |  |  |  |
| `mfx_subclasa` | numeric(10,0) |  |  | Fixed Asset Subclass |  |  |  |
| `a_asset_class_uu` | character varying(36) |  |  | A_Asset_Class_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `a_asset_class.a_asset_class_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_asset.a_asset_class_id → a_asset_class.a_asset_class_id | NO ACTION |
| [A_ASSET_GROUP](../../../source/data-model/a/a_asset_group.md) | a_asset_group.a_asset_class_id → a_asset_class.a_asset_class_id | NO ACTION |
| `I_FIXEDASSET` | i_fixedasset.a_asset_class_id → a_asset_class.a_asset_class_id | NO ACTION |

```mermaid
erDiagram
  A_ASSET_CLASS ||--o{ A_ASSET : ""
  A_ASSET_CLASS ||--o{ A_ASSET_GROUP : ""
  A_ASSET_CLASS ||--o{ I_FIXEDASSET : ""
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

29 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_VALUE_2004 | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_ASSET_CLASS_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.a_asset_class.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
