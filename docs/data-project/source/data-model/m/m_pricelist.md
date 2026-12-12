---
title: "M_PRICELIST"
order: 65
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.5ca279
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_PRICELIST

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_PriceList`, access level 3 - Client - Org.

## Columns

20 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `m_pricelist_id` | Price List | numeric(10,0) | PK | yes |  | Unique identifier of a Price List |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `basepricelist_id` | Base Price List | numeric(10,0) | → [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) |  |  | Pricelist to be used, if product not found on this pricelist |
| `istaxincluded` | Price includes Tax | character(1) |  | yes | `Y` yes, `N` no | Tax is included in the price; default `'N'::bpchar` |
| `issopricelist` | Sales Price list | character(1) |  | yes | `Y` yes, `N` no | This is a Sales Price List; default `'Y'::bpchar` |
| `isdefault` | Default | character(1) |  | yes | `Y` yes, `N` no | Default value; default `'N'::bpchar` |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) | yes |  | The Currency for this record |
| `enforcepricelimit` | Enforce price limit | character(1) |  | yes | `Y` yes, `N` no | Do not allow prices below the limit price; default `'N'::bpchar` |
| `priceprecision` | Price Precision | numeric(10,0) |  | yes |  | Precision (number of decimals) for the Price; default `2` |
| `ismandatory` | Mandatory | character(1) |  |  | `Y` yes, `N` no | Data entry is required in this column; default `'N'::bpchar` |
| `ispresentforproduct` | Is Present For Product | character(1) |  |  | `Y` yes, `N` no | Is Present For Product; default `'N'::bpchar` |
| `m_pricelist_uu` | M_PriceList_UU | character varying(36) |  |  |  | M_PriceList_UU; default `NULL::character varying` |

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

declared: read (all 7 rows).

| actor | name |
|---|---|
| component | `org.adempiere.base` |
| component | `org.adempiere.base.callout` |
| component | `org.adempiere.base.process` |
| component | `org.adempiere.ui.zk` |
| routine | [M_PRICELIST_CREATE](../../../source/logic/m_pricelist_create.md) |
| routine | `m_product_substituterelated_v` |
| routine | `rv_m_forecast` |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_pricelist.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
