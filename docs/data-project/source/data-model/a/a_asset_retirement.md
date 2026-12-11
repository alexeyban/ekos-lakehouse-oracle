---
title: "A_ASSET_RETIREMENT"
order: 18
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.7e4ead
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# A_ASSET_RETIREMENT

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset_Retirement`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `a_asset_retirement_id` | numeric(10,0) | PK | yes | Asset Retirement |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `a_asset_id` | numeric(10,0) |  | yes | Asset | [A_ASSET](../../../source/data-model/a/a_asset.md) |  |  |
| `assetvalueamt` | numeric |  | yes | Asset value |  |  |  |
| `assetmarketvalueamt` | numeric |  | yes | Market value Amount |  |  |  |
| `c_invoiceline_id` | numeric(10,0) |  |  | Invoice Line | [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) |  |  |
| `a_asset_retirement_uu` | character varying(36) |  |  | A_Asset_Retirement_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `a_asset_retirement.a_asset_retirement_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_asset_retirement.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | a_asset_retirement.c_invoiceline_id → c_invoiceline.c_invoiceline_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [A_ASSET_CHANGE](../../../source/data-model/a/a_asset_change.md) | a_asset_change.a_asset_retirement_id → a_asset_retirement.a_asset_retirement_id | NO ACTION |

```mermaid
erDiagram
  A_ASSET ||--o{ A_ASSET_RETIREMENT : ""
  A_ASSET_RETIREMENT ||--o{ A_ASSET_CHANGE : ""
  C_INVOICELINE ||--o{ A_ASSET_RETIREMENT : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

9 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_ASSET_RETIREMENT_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.a_asset_retirement.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
