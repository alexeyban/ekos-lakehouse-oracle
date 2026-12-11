---
title: "A_ASSET_INFO_FIN"
order: 12
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.733ee7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# A_ASSET_INFO_FIN

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset_Info_Fin`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `a_asset_info_fin_id` | numeric(10,0) | PK | yes | Asset Info Financial ID |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `a_due_on` | character varying(22) |  |  | Asset Due On |  |  |  |
| `a_finance_meth` | character varying(2) |  |  | Asset Finance Method |  |  |  |
| `a_purchase_option` | character(1) |  |  | Purchase Option |  |  |  |
| `a_purchase_option_credit_per` | numeric |  |  | Purchase Option Credit % |  |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `textmsg` | character varying(510) |  |  | Text Message |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `a_purchase_price` | numeric |  |  | Purchase Price |  |  |  |
| `a_purchase_option_credit` | numeric(10,0) |  |  | Purchase Option Credit |  |  |  |
| `a_monthly_payment` | numeric |  |  | Asset Monthly Payment |  |  |  |
| `a_expired_date` | timestamp without time zone |  |  | Asset Expired Date |  |  |  |
| `a_contract_date` | timestamp without time zone |  |  | Contract Date |  |  |  |
| `a_asset_id` | numeric(10,0) |  | yes | Asset | [A_ASSET](../../../source/data-model/a/a_asset.md) |  |  |
| `a_asset_info_fin_uu` | character varying(36) |  |  | A_Asset_Info_Fin_UU |  |  |  |
| `processed` | character(1) |  |  | Processed |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `a_asset_info_fin.a_asset_info_fin_a_purchase_option_check` | `a_purchase_option = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_info_fin.a_asset_info_fin_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_info_fin.a_asset_info_fin_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_asset_info_fin.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | a_asset_info_fin.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  A_ASSET ||--o{ A_ASSET_INFO_FIN : ""
  C_BPARTNER ||--o{ A_ASSET_INFO_FIN : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

28 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_FINANCE_METH | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_ASSET_INFO_FIN_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | TEXTMSG | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.a_asset_info_fin.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
