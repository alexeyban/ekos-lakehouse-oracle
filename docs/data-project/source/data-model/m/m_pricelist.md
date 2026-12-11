---
title: "M_PRICELIST"
order: 65
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.75f7a3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_PRICELIST

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_PriceList`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_pricelist_id` | numeric(10,0) | PK | yes | Price List |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `basepricelist_id` | numeric(10,0) |  |  | Base Price List | [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) |  |  |
| `istaxincluded` | character(1) |  | yes | Price includes Tax |  |  |  |
| `issopricelist` | character(1) |  | yes | Sales Price list |  |  |  |
| `isdefault` | character(1) |  | yes | Default |  |  |  |
| `c_currency_id` | numeric(10,0) |  | yes | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `enforcepricelimit` | character(1) |  | yes | Enforce price limit |  |  |  |
| `priceprecision` | numeric(10,0) |  | yes | Price Precision |  |  |  |
| `ismandatory` | character(1) |  |  | Mandatory |  |  |  |
| `ispresentforproduct` | character(1) |  |  | Is Present For Product |  |  |  |
| `m_pricelist_uu` | character varying(36) |  |  | M_PriceList_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `m_pricelist.m_pricelist_enforcepricelimit_check` | `enforcepricelimit = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_pricelist.m_pricelist_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_pricelist.m_pricelist_issopricelist_check` | `issopricelist = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_pricelist.m_pricelist_istaxincluded_check` | `istaxincluded = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | m_pricelist.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) | m_pricelist.basepricelist_id → m_pricelist.m_pricelist_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [B_TOPICTYPE](../../../source/data-model/b/b_topictype.md) | b_topictype.m_pricelist_id → m_pricelist.m_pricelist_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_bpartner.m_pricelist_id → m_pricelist.m_pricelist_id | SET NULL |
| [C_BP_GROUP](../../../source/data-model/c/c_bp_group.md) | c_bp_group.m_pricelist_id → m_pricelist.m_pricelist_id | SET NULL |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_invoice.m_pricelist_id → m_pricelist.m_pricelist_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_order.m_pricelist_id → m_pricelist.m_pricelist_id | NO ACTION |
| [C_POS](../../../source/data-model/c/c_pos.md) | c_pos.m_pricelist_id → m_pricelist.m_pricelist_id | NO ACTION |
| `I_INVOICE` | i_invoice.m_pricelist_id → m_pricelist.m_pricelist_id | SET NULL |
| `I_ORDER` | i_order.m_pricelist_id → m_pricelist.m_pricelist_id | SET NULL |
| `I_PRICELIST` | i_pricelist.m_pricelist_id → m_pricelist.m_pricelist_id | NO ACTION |
| [M_FORECAST](../../../source/data-model/m/m_forecast.md) | m_forecast.m_pricelist_id → m_pricelist.m_pricelist_id | NO ACTION |
| [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) | m_pricelist.basepricelist_id → m_pricelist.m_pricelist_id | NO ACTION |
| [M_PRICELIST_TRL](../../../source/data-model/m/m_pricelist_trl.md) | m_pricelist_trl.m_pricelist_id → m_pricelist.m_pricelist_id | CASCADE |
| [M_PRICELIST_VERSION](../../../source/data-model/m/m_pricelist_version.md) | m_pricelist_version.m_pricelist_id → m_pricelist.m_pricelist_id | CASCADE |
| [M_PROMOTIONPRECONDITION](../../../source/data-model/m/m_promotionprecondition.md) | m_promotionprecondition.m_pricelist_id → m_pricelist.m_pricelist_id | NO ACTION |
| [M_REQUISITION](../../../source/data-model/m/m_requisition.md) | m_requisition.m_pricelist_id → m_pricelist.m_pricelist_id | NO ACTION |
| [S_TIMEEXPENSE](../../../source/data-model/s/s_timeexpense.md) | s_timeexpense.m_pricelist_id → m_pricelist.m_pricelist_id | NO ACTION |
| [U_POSTERMINAL](../../../source/data-model/u/u_posterminal.md) | u_posterminal.po_pricelist_id → m_pricelist.m_pricelist_id | NO ACTION |
| [W_BASKET](../../../source/data-model/w/w_basket.md) | w_basket.m_pricelist_id → m_pricelist.m_pricelist_id | NO ACTION |
| [W_STORE](../../../source/data-model/w/w_store.md) | w_store.m_pricelist_id → m_pricelist.m_pricelist_id | NO ACTION |

```mermaid
erDiagram
  C_CURRENCY ||--o{ M_PRICELIST : ""
  M_PRICELIST ||--o{ B_TOPICTYPE : ""
  M_PRICELIST ||--o{ C_BPARTNER : ""
  M_PRICELIST ||--o{ C_BP_GROUP : ""
  M_PRICELIST ||--o{ C_INVOICE : ""
  M_PRICELIST ||--o{ C_ORDER : ""
  M_PRICELIST ||--o{ C_POS : ""
  M_PRICELIST ||--o{ I_INVOICE : ""
  M_PRICELIST ||--o{ I_ORDER : ""
  M_PRICELIST ||--o{ I_PRICELIST : ""
  M_PRICELIST ||--o{ M_FORECAST : ""
  M_PRICELIST ||--o{ M_PRICELIST : ""
  M_PRICELIST ||--o{ M_PRICELIST_TRL : ""
  M_PRICELIST ||--o{ M_PRICELIST_VERSION : ""
  M_PRICELIST ||--o{ M_PROMOTIONPRECONDITION : ""
  M_PRICELIST ||--o{ M_REQUISITION : ""
  M_PRICELIST ||--o{ S_TIMEEXPENSE : ""
  M_PRICELIST ||--o{ U_POSTERMINAL : ""
  M_PRICELIST ||--o{ W_BASKET : ""
  M_PRICELIST ||--o{ W_STORE : ""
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
| component | `org.adempiere.base.callout` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |
| routine | [M_PRICELIST_CREATE](../../../source/logic/m_pricelist_create.md) | read |  |  |
| routine | `m_product_substituterelated_v` | read |  |  |
| routine | `rv_m_forecast` | read |  |  |

## Schema history

18 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.m_pricelist.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
