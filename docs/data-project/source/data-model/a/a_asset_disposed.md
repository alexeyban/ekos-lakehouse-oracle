---
title: "A_ASSET_DISPOSED"
order: 8
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.15eefa
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# A_ASSET_DISPOSED

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset_Disposed`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `a_asset_disposed_id` | numeric(10,0) | PK | yes | Asset Disposed |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `a_asset_id` | numeric(10,0) |  | yes | Asset | [A_ASSET](../../../source/data-model/a/a_asset.md) |  |  |
| `a_disposed_date` | timestamp without time zone |  | yes | Disposed Date |  |  |  |
| `a_disposed_reason` | character varying(10) |  |  | Disposed Reason |  |  |  |
| `c_period_id` | numeric(10,0) |  |  | Period | [C_PERIOD](../../../source/data-model/c/c_period.md) |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `datedoc` | timestamp without time zone |  | yes | Document Date |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `processing` | character(1) |  | yes | Process Now |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `dateacct` | timestamp without time zone |  | yes | Account Date |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `a_proceeds` | numeric |  |  | Asset Proceeds |  |  |  |
| `a_disposed_method` | character varying(2) |  | yes | Disposed Method |  |  |  |
| `a_asset_trade_id` | numeric(10,0) |  |  | Asset Trade | [A_ASSET](../../../source/data-model/a/a_asset.md) |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `a_asset_disposed_uu` | character varying(36) |  |  | A_Asset_Disposed_UU |  |  |  |
| `docaction` | character(2) |  |  | Document Action |  |  |  |
| `docstatus` | character varying(2) |  |  | Document Status |  |  |  |
| `isapproved` | character(1) |  | yes | Approved |  |  |  |
| `documentno` | character varying(30) |  | yes | Document No |  |  |  |
| `a_activation_method` | character varying(2) |  | yes | Activation Method |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `isdisposed` | character(1) |  |  | Disposed |  |  |  |
| `a_asset_status` | character varying(2) |  |  | Asset Status |  |  |  |
| `a_disposal_amt` | numeric |  | yes | Disposal Amount |  |  |  |
| `expense` | numeric |  | yes | Expense |  |  |  |
| `a_accumulated_depr` | numeric |  | yes | Accumulated Depreciation |  |  |  |
| `postingtype` | character(1) |  | yes | Posting Type |  |  |  |
| `posted` | character(1) |  | yes | Posted |  |  |  |
| `a_accumulated_depr_delta` | numeric |  | yes | Accumulated Depreciation (delta) |  |  |  |
| `a_asset_cost` | numeric |  |  | Asset Cost |  |  |  |
| `processedon` | numeric |  |  | Processed On |  |  |  |
| `c_invoice_id` | numeric(10,0) |  |  | Invoice | [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  |
| `c_invoiceline_id` | numeric(10,0) |  |  | Invoice Line | [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) |  |  |
| `c_doctype_id` | numeric(10,0) |  |  | Document Type | [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `a_asset_disposed.a_asset_disposed_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_disposed.a_asset_disposed_isapproved_check` | `isapproved = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_disposed.a_asset_disposed_isdisposed_check` | `isdisposed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_disposed.a_asset_disposed_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_asset_disposed.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | a_asset_disposed.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | a_asset_disposed.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | a_asset_disposed.c_invoiceline_id → c_invoiceline.c_invoiceline_id | NO ACTION |
| [C_PERIOD](../../../source/data-model/c/c_period.md) | a_asset_disposed.c_period_id → c_period.c_period_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [A_DEPRECIATION_EXP](../../../source/data-model/a/a_depreciation_exp.md) | a_depreciation_exp.a_asset_disposed_id → a_asset_disposed.a_asset_disposed_id | NO ACTION |

```mermaid
erDiagram
  A_ASSET ||--o{ A_ASSET_DISPOSED : ""
  A_ASSET_DISPOSED ||--o{ A_DEPRECIATION_EXP : ""
  C_DOCTYPE ||--o{ A_ASSET_DISPOSED : ""
  C_INVOICE ||--o{ A_ASSET_DISPOSED : ""
  C_INVOICELINE ||--o{ A_ASSET_DISPOSED : ""
  C_PERIOD ||--o{ A_ASSET_DISPOSED : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

64 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.C_CostCenter_ID` | unexplained |
| `model_column_missing` | `columns.C_Department_ID` | unexplained |

## Notes

<!-- ekos:manual id="table.a_asset_disposed.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
