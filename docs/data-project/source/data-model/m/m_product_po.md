---
title: "M_PRODUCT_PO"
order: 83
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.56047d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_PRODUCT_PO

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_Product_PO`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_product_id` | numeric(10,0) | PK | yes | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `c_bpartner_id` | numeric(10,0) | PK | yes | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `iscurrentvendor` | character(1) |  | yes | Current vendor |  |  |  |
| `c_uom_id` | numeric(10,0) |  |  | UOM | [C_UOM](../../../source/data-model/c/c_uom.md) |  |  |
| `c_currency_id` | numeric(10,0) |  |  | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `pricelist` | numeric |  |  | List Price |  |  |  |
| `pricepo` | numeric |  |  | PO Price |  |  |  |
| `priceeffective` | timestamp without time zone |  |  | Price effective |  |  |  |
| `pricelastpo` | numeric |  |  | Last PO Price |  |  |  |
| `pricelastinv` | numeric |  |  | Last Invoice Price |  |  |  |
| `vendorproductno` | character varying(40) |  | yes | Partner Product Key |  |  |  |
| `upc` | character varying(20) |  |  | UPC/EAN |  |  |  |
| `vendorcategory` | character varying(30) |  |  | Partner Category |  |  |  |
| `discontinued` | character(1) |  |  | Discontinued |  |  |  |
| `discontinuedby` | timestamp without time zone |  |  |  |  |  |  |
| `order_min` | numeric |  |  | Minimum Order Qty |  |  |  |
| `order_pack` | numeric |  |  | Order Pack Qty |  |  |  |
| `costperorder` | numeric |  |  | Cost per Order |  |  |  |
| `deliverytime_promised` | numeric(10,0) |  |  | Promised Delivery Time |  |  |  |
| `deliverytime_actual` | numeric(10,0) |  |  | Actual Delivery Time |  |  |  |
| `qualityrating` | numeric |  |  | Quality Rating |  |  |  |
| `royaltyamt` | numeric |  |  | Royalty Amount |  |  |  |
| `manufacturer` | character varying(30) |  |  | Manufacturer |  |  |  |
| `discontinuedat` | timestamp without time zone |  |  | Discontinued At |  |  |  |
| `m_product_po_uu` | character varying(36) |  |  | M_Product_PO_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `m_product_po.m_product_po_discontinued_check` | `discontinued = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_product_po.m_product_po_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_product_po.m_product_po_iscurrentvendor_check` | `iscurrentvendor = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | m_product_po.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | m_product_po.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | m_product_po.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | m_product_po.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_UOM](../../../source/data-model/c/c_uom.md) | m_product_po.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_product_po.m_product_id → m_product.m_product_id | CASCADE |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_CLIENT ||--o{ M_PRODUCT_PO : ""
  AD_ORG ||--o{ M_PRODUCT_PO : ""
  C_BPARTNER ||--o{ M_PRODUCT_PO : ""
  C_CURRENCY ||--o{ M_PRODUCT_PO : ""
  C_UOM ||--o{ M_PRODUCT_PO : ""
  M_PRODUCT ||--o{ M_PRODUCT_PO : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 18 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| component | `org.adempiere.base.process` | read, insert, update |  |  |
| routine | [M_PRICELIST_CREATE](../../../source/logic/m_pricelist_create.md) | read, update |  |  |
| component | `org.adempiere.ui` | read |  |  |
| routine | `c_invoice_createfrom_v` | read |  |  |
| routine | `c_order_linetax_v` | read |  |  |
| routine | `c_order_linetax_vt` | read |  |  |
| routine | `m_inout_createfrom_v` | read |  |  |
| routine | `rv_c_invoice_customervendqtr` | read |  |  |
| routine | `rv_c_invoice_vendormonth` | read |  |  |
| routine | `rv_m_transaction` | read |  |  |

## Schema history

30 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-06T18:11 | i7.1z | `modify_column` | Manufacturer | IDEMPIERE-4398 |

## Notes

<!-- ekos:manual id="table.m_product_po.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
