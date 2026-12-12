---
title: "M_PRODUCT_PO"
order: 83
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.30747f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_PRODUCT_PO

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_Product_PO`, access level 3 - Client - Org.

## Columns

32 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `m_product_id` | Product | numeric(10,0) | PK → [M_PRODUCT](../../../source/data-model/m/m_product.md) | yes | Product, Service, Item |
| `c_bpartner_id` | Business Partner | numeric(10,0) | PK → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | yes | Identifies a Business Partner |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `iscurrentvendor` | Current vendor | character(1) |  | yes | Use this Vendor for pricing and stock replenishment; default `'Y'::bpchar` |
| `c_uom_id` | UOM | numeric(10,0) | → [C_UOM](../../../source/data-model/c/c_uom.md) |  | Unit of Measure |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  | The Currency for this record |
| `pricelist` | List Price | numeric |  |  | List Price; default `0` |
| `pricepo` | PO Price | numeric |  |  | Price based on a purchase order; default `0` |
| `priceeffective` | Price effective | timestamp without time zone |  |  | Effective Date of Price |
| `pricelastpo` | Last PO Price | numeric |  |  | Price of the last purchase order for the product; default `0` |
| `pricelastinv` | Last Invoice Price | numeric |  |  | Price of the last invoice for the product; default `0` |
| `vendorproductno` | Partner Product Key | character varying(40) |  | yes | Product Key of the Business Partner |
| `upc` | UPC/EAN | character varying(20) |  |  | Bar Code (Universal Product Code or its superset European Article Number) |
| `vendorcategory` | Partner Category | character varying(30) |  |  | Product Category of the Business Partner |
| `discontinued` | Discontinued | character(1) |  |  | This product is no longer available; default `'N'::bpchar` |
| `discontinuedby` |  | timestamp without time zone |  |  |  |
| `order_min` | Minimum Order Qty | numeric |  |  | Minimum order quantity in UOM; default `0` |
| `order_pack` | Order Pack Qty | numeric |  |  | Package order size in UOM (e.g. order set of 5 units); default `0` |
| `costperorder` | Cost per Order | numeric |  |  | Fixed Cost Per Order; default `0` |
| `deliverytime_promised` | Promised Delivery Time | numeric(10,0) |  |  | Promised days between order and delivery |
| `deliverytime_actual` | Actual Delivery Time | numeric(10,0) |  |  | Actual days between order and delivery |
| `qualityrating` | Quality Rating | numeric |  |  | Method for rating vendors |
| `royaltyamt` | Royalty Amount | numeric |  |  | (Included) Amount for copyright, etc.; default `0` |
| `manufacturer` | Manufacturer | character varying(30) |  |  | Manufacturer of the Product |
| `discontinuedat` | Discontinued At | timestamp without time zone |  |  | Discontinued At indicates Date when product was discontinued |
| `m_product_po_uu` | M_Product_PO_UU | character varying(36) |  |  | M_Product_PO_UU; default `NULL::character varying` |

values is given for 3 of 32 rows only: `isactive` (`Y` yes, `N` no); `iscurrentvendor` (`Y` yes, `N` no); `discontinued` (`Y` yes, `N` no).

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

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| component | `org.adempiere.base.process` | read, insert, update |
| routine | [M_PRICELIST_CREATE](../../../source/logic/m_pricelist_create.md) | read, update |
| component | `org.adempiere.ui` | read |
| routine | `c_invoice_createfrom_v` | read |
| routine | `c_order_linetax_v` | read |
| routine | `c_order_linetax_vt` | read |
| routine | `m_inout_createfrom_v` | read |
| routine | `rv_c_invoice_customervendqtr` | read |
| routine | `rv_c_invoice_vendormonth` | read |
| routine | `rv_m_transaction` | read |

## Schema history

30 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2020-08-06T18:11 | i7.1z | `modify_column` | IDEMPIERE-4398 |

column is given for 1 of 15 rows only: 2020-08-06T18:11 i7.1z (Manufacturer).

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_product_po.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
