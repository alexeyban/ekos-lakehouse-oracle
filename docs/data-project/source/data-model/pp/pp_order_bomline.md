---
title: "PP_ORDER_BOMLINE"
order: 6
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.d81159
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# PP_ORDER_BOMLINE

Area [PP](../../../source/data-model/pp/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_PP_Order_BOMLine`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `description` | character varying(255) |  |  | Description |  |  |  |
| `feature` | character varying(30) |  |  | Feature |  |  |  |
| `m_product_id` | numeric(10,0) |  | yes | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `backflushgroup` | character varying(30) |  |  | Backflush Group |  |  |  |
| `c_uom_id` | numeric(10,0) |  | yes | UOM | [C_UOM](../../../source/data-model/c/c_uom.md) |  |  |
| `componenttype` | character(2) |  |  | Component Type |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `datedelivered` | timestamp without time zone |  |  | Date Delivered |  |  |  |
| `forecast` | numeric |  |  | Forecast |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `iscritical` | character(1) |  | yes | Is Critical Component |  |  |  |
| `isqtypercentage` | character(1) |  |  | Is Qty Percentage |  |  |  |
| `issuemethod` | character(1) |  |  | Issue Method |  |  |  |
| `leadtimeoffset` | numeric(10,0) |  |  | Lead Time Offset |  |  |  |
| `line` | numeric(10,0) |  | yes | Line No |  |  |  |
| `m_attributesetinstance_id` | numeric(10,0) |  |  | Attribute Set Instance | [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  |
| `m_changenotice_id` | numeric(10,0) |  |  | Change Notice | [M_CHANGENOTICE](../../../source/data-model/m/m_changenotice.md) |  |  |
| `m_locator_id` | numeric(10,0) |  |  | Locator | [M_LOCATOR](../../../source/data-model/m/m_locator.md) |  |  |
| `m_warehouse_id` | numeric(10,0) |  | yes | Warehouse | [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) |  |  |
| `pp_order_bomline_id` | numeric(10,0) | PK | yes | Manufacturing Order BOM Line |  |  |  |
| `pp_order_bom_id` | numeric(10,0) |  | yes | Manufacturing Order BOM | [PP_ORDER_BOM](../../../source/data-model/pp/pp_order_bom.md) |  |  |
| `pp_order_id` | numeric(10,0) |  | yes | Manufacturing Order | [PP_ORDER](../../../source/data-model/pp/pp_order.md) |  |  |
| `qtybom` | numeric |  | yes | Quantity |  |  |  |
| `qtybatch` | numeric |  | yes | Quantity in % |  |  |  |
| `qtydelivered` | numeric |  | yes | Delivered Quantity |  |  |  |
| `qtyentered` | numeric |  |  | Quantity |  |  |  |
| `qtypost` | numeric |  | yes | Qty Post |  |  |  |
| `qtyreject` | numeric |  | yes | Qty Reject |  |  |  |
| `qtyrequiered` | numeric |  | yes | Qty Required |  |  |  |
| `qtyreserved` | numeric |  | yes | Reserved Quantity |  |  |  |
| `qtyscrap` | numeric |  | yes | Scrap % |  |  |  |
| `scrap` | numeric |  |  | Scrap % |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `validfrom` | timestamp without time zone |  | yes | Valid from |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `validto` | timestamp without time zone |  |  | Valid to |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `assay` | numeric |  |  | Quantity Assay |  |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `costallocationperc` | numeric |  |  | Cost Allocation Percent |  |  |  |
| `pp_order_bomline_uu` | character varying(36) |  |  | PP_Order_BOMLine_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `pp_order_bomline.pp_order_bomline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_order_bomline.pp_order_bomline_iscritical_check` | `iscritical = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_order_bomline.pp_order_bomline_isqtypercentage_check` | `isqtypercentage = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | pp_order_bomline.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [C_UOM](../../../source/data-model/c/c_uom.md) | pp_order_bomline.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | pp_order_bomline.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_CHANGENOTICE](../../../source/data-model/m/m_changenotice.md) | pp_order_bomline.m_changenotice_id → m_changenotice.m_changenotice_id | NO ACTION |
| [M_LOCATOR](../../../source/data-model/m/m_locator.md) | pp_order_bomline.m_locator_id → m_locator.m_locator_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | pp_order_bomline.m_product_id → m_product.m_product_id | NO ACTION |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | pp_order_bomline.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| [PP_ORDER](../../../source/data-model/pp/pp_order.md) | pp_order_bomline.pp_order_id → pp_order.pp_order_id | NO ACTION |
| [PP_ORDER_BOM](../../../source/data-model/pp/pp_order_bom.md) | pp_order_bomline.pp_order_bom_id → pp_order_bom.pp_order_bom_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) | pp_cost_collector.pp_order_bomline_id → pp_order_bomline.pp_order_bomline_id | NO ACTION |
| [PP_MRP](../../../source/data-model/pp/pp_mrp.md) | pp_mrp.pp_order_bomline_id → pp_order_bomline.pp_order_bomline_id | NO ACTION |
| [PP_ORDER_BOMLINE_TRL](../../../source/data-model/pp/pp_order_bomline_trl.md) | pp_order_bomline_trl.pp_order_bomline_id → pp_order_bomline.pp_order_bomline_id | NO ACTION |

```mermaid
erDiagram
  AD_USER ||--o{ PP_ORDER_BOMLINE : ""
  C_UOM ||--o{ PP_ORDER_BOMLINE : ""
  M_ATTRIBUTESETINSTANCE ||--o{ PP_ORDER_BOMLINE : ""
  M_CHANGENOTICE ||--o{ PP_ORDER_BOMLINE : ""
  M_LOCATOR ||--o{ PP_ORDER_BOMLINE : ""
  M_PRODUCT ||--o{ PP_ORDER_BOMLINE : ""
  M_WAREHOUSE ||--o{ PP_ORDER_BOMLINE : ""
  PP_ORDER ||--o{ PP_ORDER_BOMLINE : ""
  PP_ORDER_BOM ||--o{ PP_ORDER_BOMLINE : ""
  PP_ORDER_BOMLINE ||--o{ PP_COST_COLLECTOR : ""
  PP_ORDER_BOMLINE ||--o{ PP_MRP : ""
  PP_ORDER_BOMLINE ||--o{ PP_ORDER_BOMLINE_TRL : ""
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
| routine | `pp_order_bomline_v` | read |  |  |
| routine | `pp_order_bomline_vt` | read |  |  |
| routine | `rv_pp_order_bomline` | read |  |  |
| routine | `rv_pp_order_receipt_issue` | read |  |  |
| routine | `rv_pp_order_storage` | read |  |  |
| routine | `rv_pp_order_transactions` | read |  |  |

## Schema history

43 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.pp_order_bomline.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
