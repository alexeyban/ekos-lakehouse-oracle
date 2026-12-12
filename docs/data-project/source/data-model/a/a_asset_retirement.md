---
title: "A_ASSET_RETIREMENT"
order: 18
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.b8ae08
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# A_ASSET_RETIREMENT

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset_Retirement`, access level 3 - Client - Org.

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `a_asset_retirement_id` | Asset Retirement | numeric(10,0) | PK | yes | Internally used asset is not longer used. |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `a_asset_id` | Asset | numeric(10,0) | → [A_ASSET](../../../source/data-model/a/a_asset.md) | yes | Asset used internally or by customers |
| `assetvalueamt` | Asset value | numeric |  | yes | Book Value of the asset; default `0` |
| `assetmarketvalueamt` | Market value Amount | numeric |  | yes | Market value of the asset; default `0` |
| `c_invoiceline_id` | Invoice Line | numeric(10,0) | → [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) |  | Invoice Detail Line |
| `a_asset_retirement_uu` | A_Asset_Retirement_UU | character varying(36) |  |  | A_Asset_Retirement_UU; default `NULL::character varying` |

values is given for 1 of 13 rows only: `isactive` (`Y` yes, `N` no).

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.a_asset_retirement.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
