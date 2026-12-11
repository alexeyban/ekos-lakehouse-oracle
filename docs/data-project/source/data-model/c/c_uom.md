---
title: "C_UOM"
order: 191
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.900a09
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_UOM

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_UOM`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_uom_id` | numeric(10,0) | PK | yes | UOM |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `x12de355` | character varying(4) |  | yes | UOM Code |  |  |  |
| `uomsymbol` | character varying(10) |  |  | Symbol |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `stdprecision` | numeric(10,0) |  | yes | Standard Precision |  |  |  |
| `costingprecision` | numeric(10,0) |  | yes | Costing Precision |  |  |  |
| `isdefault` | character(1) |  | yes | Default |  |  |  |
| `uomtype` | character varying(2) |  |  | UOM Type |  |  |  |
| `c_uom_uu` | character varying(36) |  |  | C_UOM_UU |  |  |  |
| `uncefact` | character varying(10) |  |  | UN/CEFACT Code |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_uom.c_uom_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | c_uom.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_uom.ad_org_id → ad_org.ad_org_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENTINFO](../../../source/data-model/ad/ad_clientinfo.md) | ad_clientinfo.c_uom_length_id → c_uom.c_uom_id | NO ACTION |
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | c_invoiceline.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | c_orderline.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [C_RFQLINEQTY](../../../source/data-model/c/c_rfqlineqty.md) | c_rfqlineqty.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [C_UOM_CONVERSION](../../../source/data-model/c/c_uom_conversion.md) | c_uom_conversion.c_uom_to_id → c_uom.c_uom_id | NO ACTION |
| [C_UOM_TRL](../../../source/data-model/c/c_uom_trl.md) | c_uom_trl.c_uom_id → c_uom.c_uom_id | CASCADE |
| [DD_ORDERLINE](../../../source/data-model/dd/dd_orderline.md) | dd_orderline.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [FACT_ACCT](../../../source/data-model/fact/fact_acct.md) | fact_acct.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [GL_JOURNALLINE](../../../source/data-model/gl/gl_journalline.md) | gl_journalline.c_uom_id → c_uom.c_uom_id | NO ACTION |
| `I_FAJOURNAL` | i_fajournal.c_uom_id → c_uom.c_uom_id | NO ACTION |
| `I_FIXEDASSET` | i_fixedasset.c_uom_id → c_uom.c_uom_id | NO ACTION |
| `I_GLJOURNAL` | i_gljournal.c_uom_id → c_uom.c_uom_id | NO ACTION |
| `I_ORDER` | i_order.c_uom_id → c_uom.c_uom_id | SET NULL |
| `I_PRICELIST` | i_pricelist.c_uom_id → c_uom.c_uom_id | NO ACTION |
| `I_PRODUCT` | i_product.c_uom_id → c_uom.c_uom_id | SET NULL |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | m_inoutline.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [M_PACKAGE](../../../source/data-model/m/m_package.md) | m_package.c_uom_length_id → c_uom.c_uom_id | NO ACTION |
| [M_PACKAGEMPS](../../../source/data-model/m/m_packagemps.md) | m_packagemps.c_uom_length_id → c_uom.c_uom_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_product.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [M_PRODUCT_PO](../../../source/data-model/m/m_product_po.md) | m_product_po.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [M_REQUISITIONLINE](../../../source/data-model/m/m_requisitionline.md) | m_requisitionline.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [M_SHIPPINGTRANSACTION](../../../source/data-model/m/m_shippingtransaction.md) | m_shippingtransaction.c_uom_length_id → c_uom.c_uom_id | NO ACTION |
| [M_SHIPPINGTRANSACTIONLINE](../../../source/data-model/m/m_shippingtransactionline.md) | m_shippingtransactionline.c_uom_length_id → c_uom.c_uom_id | NO ACTION |
| [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) | pp_cost_collector.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [PP_ORDER](../../../source/data-model/pp/pp_order.md) | pp_order.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [PP_ORDER_BOM](../../../source/data-model/pp/pp_order_bom.md) | pp_order_bom.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [PP_ORDER_BOMLINE](../../../source/data-model/pp/pp_order_bomline.md) | pp_order_bomline.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [PP_PRODUCT_BOM](../../../source/data-model/pp/pp_product_bom.md) | pp_product_bom.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [PP_PRODUCT_BOMLINE](../../../source/data-model/pp/pp_product_bomline.md) | pp_product_bomline.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [S_EXPENSETYPE](../../../source/data-model/s/s_expensetype.md) | s_expensetype.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [S_RESOURCETYPE](../../../source/data-model/s/s_resourcetype.md) | s_resourcetype.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [S_TIMEEXPENSELINE](../../../source/data-model/s/s_timeexpenseline.md) | s_timeexpenseline.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [S_TRAINING](../../../source/data-model/s/s_training.md) | s_training.c_uom_id → c_uom.c_uom_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ C_UOM : ""
  AD_ORG ||--o{ C_UOM : ""
  C_UOM ||--o{ AD_CLIENTINFO : ""
  C_UOM ||--o{ C_INVOICELINE : ""
  C_UOM ||--o{ C_ORDERLINE : ""
  C_UOM ||--o{ C_RFQLINEQTY : ""
  C_UOM ||--o{ C_UOM_CONVERSION : ""
  C_UOM ||--o{ C_UOM_TRL : ""
  C_UOM ||--o{ DD_ORDERLINE : ""
  C_UOM ||--o{ FACT_ACCT : ""
  C_UOM ||--o{ GL_JOURNALLINE : ""
  C_UOM ||--o{ I_FAJOURNAL : ""
  C_UOM ||--o{ I_FIXEDASSET : ""
  C_UOM ||--o{ I_GLJOURNAL : ""
  C_UOM ||--o{ I_ORDER : ""
  C_UOM ||--o{ I_PRICELIST : ""
  C_UOM ||--o{ I_PRODUCT : ""
  C_UOM ||--o{ M_INOUTLINE : ""
  C_UOM ||--o{ M_PACKAGE : ""
  C_UOM ||--o{ M_PACKAGEMPS : ""
  C_UOM ||--o{ M_PRODUCT : ""
  C_UOM ||--o{ M_PRODUCT_PO : ""
  C_UOM ||--o{ M_REQUISITIONLINE : ""
  C_UOM ||--o{ M_SHIPPINGTRANSACTION : ""
  C_UOM ||--o{ M_SHIPPINGTRANSACTIONLINE : ""
  C_UOM ||--o{ PP_COST_COLLECTOR : ""
  C_UOM ||--o{ PP_ORDER : ""
  C_UOM ||--o{ PP_ORDER_BOM : ""
  C_UOM ||--o{ PP_ORDER_BOMLINE : ""
```

6 more neighbour(s) not drawn.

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
| component | `org.adempiere.ui` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |
| routine | [BOMQTYONHAND](../../../source/logic/bomqtyonhand.md) | read |  |  |
| routine | [BOMQTYONHANDFORRESERVATION](../../../source/logic/bomqtyonhandforreservation.md) | read |  |  |
| routine | [BOMQTYORDERED](../../../source/logic/bomqtyordered.md) | read |  |  |
| routine | [BOMQTYRESERVED](../../../source/logic/bomqtyreserved.md) | read |  |  |
| routine | [BOMQtyOnHand](../../../source/logic/bomqtyonhand.md) | read |  |  |
| routine | [BOMQtyOnHandForReservation](../../../source/logic/bomqtyonhandforreservation.md) | read |  |  |
| routine | [Bomqtyonhand](../../../source/logic/bomqtyonhand.md) | read |  |  |
| routine | [BomqtyonhandASI](../../../source/logic/bomqtyonhandasi.md) | read |  |  |
| routine | [Bomqtyordered](../../../source/logic/bomqtyordered.md) | read |  |  |
| routine | [BomqtyorderedASI](../../../source/logic/bomqtyorderedasi.md) | read |  |  |
| routine | [Bomqtyreserved](../../../source/logic/bomqtyreserved.md) | read |  |  |
| routine | [BomqtyreservedASI](../../../source/logic/bomqtyreservedasi.md) | read |  |  |
| routine | [bomqtyonhand](../../../source/logic/bomqtyonhand.md) | read |  |  |
| routine | [bomqtyordered](../../../source/logic/bomqtyordered.md) | read |  |  |
| routine | [bomqtyreserved](../../../source/logic/bomqtyreserved.md) | read |  |  |
| routine | `c_invoice_createfrom_v` | read |  |  |
| routine | `c_invoice_linetax_v` | read |  |  |
| routine | `c_invoice_linetax_vt` | read |  |  |
| routine | `c_order_linetax_v` | read |  |  |
| routine | `c_order_linetax_vt` | read |  |  |
| routine | `c_rfqresponseline_v` | read |  |  |
| routine | `c_rfqresponseline_vt` | read |  |  |
| routine | `c_rfqresponselineqty_v` | read |  |  |
| routine | `c_rfqresponselineqty_vt` | read |  |  |
| routine | `m_inout_createfrom_v` | read |  |  |
| routine | `m_inout_line_v` | read |  |  |
| routine | `m_inout_line_vt` | read |  |  |
| routine | `m_inout_lineconfirm_v` | read |  |  |
| routine | `m_packagelines_avail_v` | read |  |  |
| routine | [prodqtyordered](../../../source/logic/prodqtyordered.md) | read |  |  |
| routine | [prodqtyreserved](../../../source/logic/prodqtyreserved.md) | read |  |  |
| routine | `rv_fact_adaxa` | read |  |  |
| routine | `rv_pp_order_receipt_issue` | read |  |  |
| routine | `rv_warehouseprice` | read |  |  |

## Schema history

31 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-03-19T14:08 | iD11 | `add_column` | UNCEFACT | IDEMPIERE-6068 |
| 2024-03-19T14:08 | iD11 | `add_column` | UNCEFACT | IDEMPIERE-6068 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | X12DE355 | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_UOM_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.c_uom.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
