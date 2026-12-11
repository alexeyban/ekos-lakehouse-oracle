---
title: "A_DEPRECIATION_BUILD"
order: 28
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.fb4fd5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# A_DEPRECIATION_BUILD

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Depreciation_Build`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `a_depreciation_build_id` | numeric(10,0) | PK | yes | Build Depreciation |  |  |  |
| `ad_client_id` | numeric(10,0) |  |  | Tenant |  |  |  |
| `a_end_asset_id` | numeric(10,0) |  |  | To Asset | [A_ASSET](../../../source/data-model/a/a_asset.md) |  |  |
| `c_period_id` | numeric(10,0) |  |  | Period | [C_PERIOD](../../../source/data-model/c/c_period.md) |  |  |
| `createdby` | numeric(10,0) |  |  | Created By |  |  |  |
| `datedoc` | timestamp without time zone |  |  | Document Date |  |  |  |
| `periodno` | numeric(10,0) |  |  | Period No |  |  |  |
| `processed` | character(1) |  |  | Processed |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  |  | Updated By |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `postingtype` | character(1) |  |  | Posting Type |  |  |  |
| `isactive` | character(1) |  |  | Active |  |  |  |
| `dateacct` | timestamp without time zone |  |  | Account Date |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `a_start_asset_id` | numeric(10,0) |  |  | From Asset | [A_ASSET](../../../source/data-model/a/a_asset.md) |  |  |
| `ad_org_id` | numeric(10,0) |  |  | Organization |  |  |  |
| `a_depreciation_build_uu` | character varying(36) |  |  | A_Depreciation_Build_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `a_depreciation_build.a_depreciation_build_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_depreciation_build.a_depreciation_build_processing_check` | `processing = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_depreciation_build.a_end_asset_id → a_asset.a_asset_id | NO ACTION |
| [C_PERIOD](../../../source/data-model/c/c_period.md) | a_depreciation_build.c_period_id → c_period.c_period_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  A_ASSET ||--o{ A_DEPRECIATION_BUILD : ""
  C_PERIOD ||--o{ A_DEPRECIATION_BUILD : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

19 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_DEPRECIATION_BUILD_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |

## Notes

<!-- ekos:manual id="table.a_depreciation_build.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
