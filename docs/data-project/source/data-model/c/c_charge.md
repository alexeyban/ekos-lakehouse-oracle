---
title: "C_CHARGE"
order: 48
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.819139
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_CHARGE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Charge`, access level 3 - Client - Org.

## Columns

18 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_charge_id` | Charge | numeric(10,0) | PK | yes |  | Additional document charges |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `chargeamt` | Charge amount | numeric |  | yes |  | Charge Amount; default `0` |
| `issametax` | Same Tax | character(1) |  | yes | `Y` yes, `N` no | Use the same tax as the main transaction; default `'N'::bpchar` |
| `issamecurrency` | Same Currency | character(1) |  | yes | `Y` yes, `N` no | Same Currency; default `'N'::bpchar` |
| `c_taxcategory_id` | Tax Category | numeric(10,0) | → [C_TAXCATEGORY](../../../source/data-model/c/c_taxcategory.md) |  |  | Tax Category |
| `istaxincluded` | Price includes Tax | character(1) |  | yes | `Y` yes, `N` no | Tax is included in the price; default `'N'::bpchar` |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner |
| `c_chargetype_id` | Charge Type | numeric(10,0) | → [C_CHARGETYPE](../../../source/data-model/c/c_chargetype.md) |  |  | Charge Type |
| `c_charge_uu` | C_Charge_UU | character varying(36) |  |  |  | C_Charge_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `c_charge.c_charge_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_charge.c_charge_issamecurrency_check` | `issamecurrency = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_charge.c_charge_issametax_check` | `issametax = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_charge.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_CHARGETYPE](../../../source/data-model/c/c_chargetype.md) | c_charge.c_chargetype_id → c_chargetype.c_chargetype_id | NO ACTION |
| [C_TAXCATEGORY](../../../source/data-model/c/c_taxcategory.md) | c_charge.c_taxcategory_id → c_taxcategory.c_taxcategory_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENTINFO](../../../source/data-model/ad/ad_clientinfo.md) | ad_clientinfo.c_chargefreight_id → c_charge.c_charge_id | NO ACTION |
| [A_ASSET_ADDITION](../../../source/data-model/a/a_asset_addition.md) | a_asset_addition.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_ALLOCATIONLINE](../../../source/data-model/c/c_allocationline.md) | c_allocationline.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_BANKSTATEMENTLINE](../../../source/data-model/c/c_bankstatementline.md) | c_bankstatementline.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_BANKTRANSFER](../../../source/data-model/c/c_banktransfer.md) | c_banktransfer.from_c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_CASHLINE](../../../source/data-model/c/c_cashline.md) | c_cashline.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_CASHPLANLINE](../../../source/data-model/c/c_cashplanline.md) | c_cashplanline.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_CHARGE_ACCT](../../../source/data-model/c/c_charge_acct.md) | c_charge_acct.c_charge_id → c_charge.c_charge_id | CASCADE |
| [C_CHARGE_TRL](../../../source/data-model/c/c_charge_trl.md) | c_charge_trl.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_COMMISSION](../../../source/data-model/c/c_commission.md) | c_commission.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_invoice.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_INVOICEBATCHLINE](../../../source/data-model/c/c_invoicebatchline.md) | c_invoicebatchline.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | c_invoiceline.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_order.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | c_orderline.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_payment.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_PAYMENTTRANSACTION](../../../source/data-model/c/c_paymenttransaction.md) | c_paymenttransaction.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [DD_ORDER](../../../source/data-model/dd/dd_order.md) | dd_order.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [DD_ORDERLINE](../../../source/data-model/dd/dd_orderline.md) | dd_orderline.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [HR_PAYROLL](../../../source/data-model/hr/hr_payroll.md) | hr_payroll.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [HR_PROCESS](../../../source/data-model/hr/hr_process.md) | hr_process.c_charge_id → c_charge.c_charge_id | NO ACTION |
| `I_BANKSTATEMENT` | i_bankstatement.c_charge_id → c_charge.c_charge_id | SET NULL |
| `I_INVENTORY` | i_inventory.c_charge_id → c_charge.c_charge_id | NO ACTION |
| `I_INVOICE` | i_invoice.c_charge_id → c_charge.c_charge_id | NO ACTION |
| `I_ORDER` | i_order.c_charge_id → c_charge.c_charge_id | NO ACTION |
| `I_PAYMENT` | i_payment.c_charge_id → c_charge.c_charge_id | SET NULL |
| [M_INOUT](../../../source/data-model/m/m_inout.md) | m_inout.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | m_inoutline.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [M_INVENTORYLINE](../../../source/data-model/m/m_inventoryline.md) | m_inventoryline.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [M_MOVEMENT](../../../source/data-model/m/m_movement.md) | m_movement.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [M_PROMOTIONREWARD](../../../source/data-model/m/m_promotionreward.md) | m_promotionreward.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [M_REQUISITIONLINE](../../../source/data-model/m/m_requisitionline.md) | m_requisitionline.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [M_RMALINE](../../../source/data-model/m/m_rmaline.md) | m_rmaline.c_charge_id → c_charge.c_charge_id | NO ACTION |

```mermaid
erDiagram
  C_BPARTNER ||--o{ C_CHARGE : ""
  C_CHARGE ||--o{ AD_CLIENTINFO : ""
  C_CHARGE ||--o{ A_ASSET_ADDITION : ""
  C_CHARGE ||--o{ C_ALLOCATIONLINE : ""
  C_CHARGE ||--o{ C_BANKSTATEMENTLINE : ""
  C_CHARGE ||--o{ C_BANKTRANSFER : ""
  C_CHARGE ||--o{ C_CASHLINE : ""
  C_CHARGE ||--o{ C_CASHPLANLINE : ""
  C_CHARGE ||--o{ C_CHARGE_ACCT : ""
  C_CHARGE ||--o{ C_CHARGE_TRL : ""
  C_CHARGE ||--o{ C_COMMISSION : ""
  C_CHARGE ||--o{ C_INVOICE : ""
  C_CHARGE ||--o{ C_INVOICEBATCHLINE : ""
  C_CHARGE ||--o{ C_INVOICELINE : ""
  C_CHARGE ||--o{ C_ORDER : ""
  C_CHARGE ||--o{ C_ORDERLINE : ""
  C_CHARGE ||--o{ C_PAYMENT : ""
  C_CHARGE ||--o{ C_PAYMENTTRANSACTION : ""
  C_CHARGE ||--o{ DD_ORDER : ""
  C_CHARGE ||--o{ DD_ORDERLINE : ""
  C_CHARGE ||--o{ HR_PAYROLL : ""
  C_CHARGE ||--o{ HR_PROCESS : ""
  C_CHARGE ||--o{ I_BANKSTATEMENT : ""
  C_CHARGE ||--o{ I_INVENTORY : ""
  C_CHARGE ||--o{ I_INVOICE : ""
  C_CHARGE ||--o{ I_ORDER : ""
  C_CHARGE ||--o{ I_PAYMENT : ""
  C_CHARGETYPE ||--o{ C_CHARGE : ""
  C_TAXCATEGORY ||--o{ C_CHARGE : ""
```

7 more neighbour(s) not drawn.

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

declared: read (all 13 rows).

| actor | name |
|---|---|
| component | `org.adempiere.base` |
| component | `org.adempiere.base.callout` |
| component | `org.adempiere.base.process` |
| component | `org.adempiere.ui` |
| routine | `c_invoice_createfrom_v` |
| routine | `c_invoice_linetax_v` |
| routine | `c_invoice_linetax_vt` |
| routine | `c_order_linetax_v` |
| routine | `c_order_linetax_vt` |
| routine | [invoiceDiscount](../../../source/logic/invoicediscount.md) |
| routine | `m_inout_createfrom_v` |
| routine | `m_inout_line_v` |
| routine | `m_inout_line_vt` |

## Schema history

22 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2025-06-18T14:41 | iD12 | `add_column` | IsExcludedFromDiscount | IDEMPIERE-6588 |
| 2025-06-18T14:41 | iD12 | `add_column` | IsExcludedFromDiscount | IDEMPIERE-6588 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `create_index` |  | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.C_TaxCategory_ID.nullable` | unexplained |
| `model_column_missing` | `columns.IsExcludedFromDiscount` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_charge.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
