---
title: "A_ASSET_REVAL"
order: 19
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.c98799
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# A_ASSET_REVAL

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset_Reval`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `a_asset_reval_id` | numeric(10,0) | PK | yes | Asset Revaluation |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `a_asset_id` | numeric(10,0) |  | yes | Asset | [A_ASSET](../../../source/data-model/a/a_asset.md) |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `dateacct` | timestamp without time zone |  | yes | Account Date |  |  |  |
| `datedoc` | timestamp without time zone |  |  | Document Date |  |  |  |
| `docstatus` | character varying(2) |  | yes | Document Status |  |  |  |
| `documentno` | character varying(30) |  |  | Document No |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `posted` | character(1) |  |  | Posted |  |  |  |
| `postingtype` | character(1) |  | yes | Posting Type |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `processing` | character(1) |  | yes | Process Now |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `a_asset_cost` | numeric |  |  | Asset Cost |  |  |  |
| `a_accumulated_depr` | numeric |  |  | Accumulated Depreciation |  |  |  |
| `a_asset_cost_change` | numeric |  | yes | Asset Cost Change |  |  |  |
| `a_change_acumulated_depr` | numeric |  | yes | Change Accumulated Depreciation |  |  |  |
| `docaction` | character(2) |  | yes | Document Action |  |  |  |
| `processedon` | numeric |  |  | Processed On |  |  |  |
| `a_asset_reval_uu` | character varying(36) |  |  | A_Asset_Reval_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `a_asset_reval.a_asset_reval_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_reval.a_asset_reval_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_reval.a_asset_reval_processing_check` | `processing = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_asset_reval.a_asset_id → a_asset.a_asset_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  A_ASSET ||--o{ A_ASSET_REVAL : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

33 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `modify_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `modify_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.C_CostCenter_ID` | unexplained |
| `model_column_missing` | `columns.C_Department_ID` | unexplained |

## Notes

<!-- ekos:manual id="table.a_asset_reval.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
