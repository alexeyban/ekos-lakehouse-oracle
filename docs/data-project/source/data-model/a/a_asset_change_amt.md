---
title: "A_ASSET_CHANGE_AMT"
order: 5
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.be1e47
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# A_ASSET_CHANGE_AMT

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `a_asset_change_id` | numeric(10,0) | PK | yes |  |  |  |  |
| `c_acctschema_id` | numeric(10,0) | PK | yes |  |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes |  |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes |  |  |  |  |
| `isactive` | character(1) |  | yes |  |  |  |  |
| `created` | timestamp without time zone |  | yes |  |  |  |  |
| `createdby` | numeric(10,0) |  | yes |  |  |  |  |
| `updated` | timestamp without time zone |  | yes |  |  |  |  |
| `updatedby` | numeric(10,0) |  | yes |  |  |  |  |
| `assetvalueamt` | numeric |  | yes |  |  |  |  |
| `assetmarketvalueamt` | numeric |  | yes |  |  |  |  |
| `assetbookvalueamt` | numeric |  | yes |  |  |  |  |
| `assetaccumdepreciationamt` | numeric |  | yes |  |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `a_asset_change_amt.a_asset_change_amt_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [A_ASSET_CHANGE](../../../source/data-model/a/a_asset_change.md) | a_asset_change_amt.a_asset_change_id → a_asset_change.a_asset_change_id | NO ACTION |
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | a_asset_change_amt.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  A_ASSET_CHANGE ||--o{ A_ASSET_CHANGE_AMT : ""
  C_ACCTSCHEMA ||--o{ A_ASSET_CHANGE_AMT : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

4 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

## Notes

<!-- ekos:manual id="table.a_asset_change_amt.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
