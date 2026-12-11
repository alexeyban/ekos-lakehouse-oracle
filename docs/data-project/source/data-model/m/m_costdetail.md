---
title: "M_COSTDETAIL"
order: 18
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.fd34ee
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_COSTDETAIL

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_CostDetail`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_costdetail_id` | numeric(10,0) | PK | yes | Cost Detail |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `c_acctschema_id` | numeric(10,0) |  | yes | Accounting Schema | [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) |  |  |
| `m_product_id` | numeric(10,0) |  | yes | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `m_attributesetinstance_id` | numeric(10,0) |  | yes | Attribute Set Instance | [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `m_costelement_id` | numeric(10,0) |  |  | Cost Element | [M_COSTELEMENT](../../../source/data-model/m/m_costelement.md) |  |  |
| `c_orderline_id` | numeric(10,0) |  |  | Sales Order Line | [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) |  |  |
| `m_inoutline_id` | numeric(10,0) |  |  | Shipment/Receipt Line | [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) |  |  |
| `c_invoiceline_id` | numeric(10,0) |  |  | Invoice Line | [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) |  |  |
| `m_movementline_id` | numeric(10,0) |  |  | Move Line | [M_MOVEMENTLINE](../../../source/data-model/m/m_movementline.md) |  |  |
| `m_inventoryline_id` | numeric(10,0) |  |  | Phys.Inventory Line | [M_INVENTORYLINE](../../../source/data-model/m/m_inventoryline.md) |  |  |
| `m_productionline_id` | numeric(10,0) |  |  | Production Line | [M_PRODUCTIONLINE](../../../source/data-model/m/m_productionline.md) |  |  |
| `c_projectissue_id` | numeric(10,0) |  |  | Project Issue | [C_PROJECTISSUE](../../../source/data-model/c/c_projectissue.md) |  |  |
| `issotrx` | character(1) |  | yes | Sales Transaction |  |  |  |
| `amt` | numeric |  | yes | Amount |  |  |  |
| `qty` | numeric |  | yes | Quantity |  |  |  |
| `deltaamt` | numeric |  |  | Delta Amount |  |  |  |
| `deltaqty` | numeric |  |  | Delta Quantity |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `pp_cost_collector_id` | numeric(10,0) |  |  | Manufacturing Cost Collector | [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) |  |  |
| `currentcostprice` | numeric |  |  | Current Cost Price |  |  |  |
| `currentqty` | numeric |  |  | Current Quantity |  |  |  |
| `cumulatedamt` | numeric |  |  | Accumulated Amt |  |  |  |
| `cumulatedqty` | numeric |  |  | Accumulated Qty |  |  |  |
| `m_costdetail_uu` | character varying(36) |  |  | M_CostDetail_UU |  |  |  |
| `m_matchinv_id` | numeric(10,0) |  |  | Match Invoice | [M_MATCHINV](../../../source/data-model/m/m_matchinv.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `m_costdetail.m_costdetail_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_costdetail.m_costdetail_issotrx_check` | `issotrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_costdetail.m_costdetail_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | m_costdetail.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | m_costdetail.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | m_costdetail.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | m_costdetail.c_invoiceline_id → c_invoiceline.c_invoiceline_id | NO ACTION |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | m_costdetail.c_orderline_id → c_orderline.c_orderline_id | NO ACTION |
| [C_PROJECTISSUE](../../../source/data-model/c/c_projectissue.md) | m_costdetail.c_projectissue_id → c_projectissue.c_projectissue_id | NO ACTION |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | m_costdetail.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_COSTELEMENT](../../../source/data-model/m/m_costelement.md) | m_costdetail.m_costelement_id → m_costelement.m_costelement_id | NO ACTION |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | m_costdetail.m_inoutline_id → m_inoutline.m_inoutline_id | NO ACTION |
| [M_INVENTORYLINE](../../../source/data-model/m/m_inventoryline.md) | m_costdetail.m_inventoryline_id → m_inventoryline.m_inventoryline_id | NO ACTION |
| [M_MATCHINV](../../../source/data-model/m/m_matchinv.md) | m_costdetail.m_matchinv_id → m_matchinv.m_matchinv_id | NO ACTION |
| [M_MOVEMENTLINE](../../../source/data-model/m/m_movementline.md) | m_costdetail.m_movementline_id → m_movementline.m_movementline_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_costdetail.m_product_id → m_product.m_product_id | NO ACTION |
| [M_PRODUCTIONLINE](../../../source/data-model/m/m_productionline.md) | m_costdetail.m_productionline_id → m_productionline.m_productionline_id | NO ACTION |
| [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) | m_costdetail.pp_cost_collector_id → pp_cost_collector.pp_cost_collector_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [M_COSTHISTORY](../../../source/data-model/m/m_costhistory.md) | m_costhistory.m_costdetail_id → m_costdetail.m_costdetail_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ M_COSTDETAIL : ""
  AD_ORG ||--o{ M_COSTDETAIL : ""
  C_ACCTSCHEMA ||--o{ M_COSTDETAIL : ""
  C_INVOICELINE ||--o{ M_COSTDETAIL : ""
  C_ORDERLINE ||--o{ M_COSTDETAIL : ""
  C_PROJECTISSUE ||--o{ M_COSTDETAIL : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_COSTDETAIL : ""
  M_COSTDETAIL ||--o{ M_COSTHISTORY : ""
  M_COSTELEMENT ||--o{ M_COSTDETAIL : ""
  M_INOUTLINE ||--o{ M_COSTDETAIL : ""
  M_INVENTORYLINE ||--o{ M_COSTDETAIL : ""
  M_MATCHINV ||--o{ M_COSTDETAIL : ""
  M_MOVEMENTLINE ||--o{ M_COSTDETAIL : ""
  M_PRODUCT ||--o{ M_COSTDETAIL : ""
  M_PRODUCTIONLINE ||--o{ M_COSTDETAIL : ""
  PP_COST_COLLECTOR ||--o{ M_COSTDETAIL : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_app**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| routine | `m_costmovement_v` | read |  |  |
| routine | `rv_costdetail` | read |  |  |

## Schema history

56 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-10-23T12:56 | iD12 | `add_column` | Ref_CostDetail_ID | IDEMPIERE-6203 |
| 2024-10-23T12:56 | iD12 | `add_column` | Ref_CostDetail_ID | IDEMPIERE-6203 |
| 2024-09-03T14:11 | iD12 | `add_column` | BackDateProcessedOn | IDEMPIERE-6203 |
| 2024-09-03T14:11 | iD12 | `add_column` | BackDateProcessedOn | IDEMPIERE-6203 |
| 2024-08-05T15:48 | iD12 | `add_column` | IsBackDate | IDEMPIERE-6203 |
| 2024-08-05T15:48 | iD12 | `modify_column` | DateAcct | IDEMPIERE-6203 |
| 2024-08-05T15:48 | iD12 | `add_column` | DateAcct | IDEMPIERE-6203 |
| 2024-08-05T15:48 | iD12 | `modify_column` | DateAcct | IDEMPIERE-6203 |
| 2024-08-05T15:48 | iD12 | `modify_column` | DateAcct | IDEMPIERE-6203 |
| 2024-08-05T15:48 | iD12 | `add_column` | DateAcct | IDEMPIERE-6203 |
| 2024-08-05T15:48 | iD12 | `add_column` | IsBackDate | IDEMPIERE-6203 |
| 2024-08-05T15:48 | iD12 | `modify_column` | DateAcct | IDEMPIERE-6203 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.BackDateProcessedOn` | unexplained |
| `model_column_missing` | `columns.DateAcct` | unexplained |
| `model_column_missing` | `columns.IsBackDate` | unexplained |
| `model_column_missing` | `columns.Ref_CostDetail_ID` | unexplained |

## Notes

<!-- ekos:manual id="table.m_costdetail.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
