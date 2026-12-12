---
title: "M_COSTDETAIL"
order: 18
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.abca1b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_COSTDETAIL

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_CostDetail`, access level 3 - Client - Org.

## Columns

33 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `m_costdetail_id` | Cost Detail | numeric(10,0) | PK | yes | Cost Detail Information |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes | Organizational entity within tenant |
| `c_acctschema_id` | Accounting Schema | numeric(10,0) | → [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | yes | Rules for accounting |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) | yes | Product, Service, Item |
| `m_attributesetinstance_id` | Attribute Set Instance | numeric(10,0) | → [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | yes | Product Attribute Set Instance |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `m_costelement_id` | Cost Element | numeric(10,0) | → [M_COSTELEMENT](../../../source/data-model/m/m_costelement.md) |  | Product Cost Element |
| `c_orderline_id` | Sales Order Line | numeric(10,0) | → [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) |  | Sales Order Line |
| `m_inoutline_id` | Shipment/Receipt Line | numeric(10,0) | → [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) |  | Line on Shipment or Receipt document |
| `c_invoiceline_id` | Invoice Line | numeric(10,0) | → [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) |  | Invoice Detail Line |
| `m_movementline_id` | Move Line | numeric(10,0) | → [M_MOVEMENTLINE](../../../source/data-model/m/m_movementline.md) |  | Inventory Move document Line |
| `m_inventoryline_id` | Phys.Inventory Line | numeric(10,0) | → [M_INVENTORYLINE](../../../source/data-model/m/m_inventoryline.md) |  | Unique line in an Inventory document |
| `m_productionline_id` | Production Line | numeric(10,0) | → [M_PRODUCTIONLINE](../../../source/data-model/m/m_productionline.md) |  | Document Line representing a production |
| `c_projectissue_id` | Project Issue | numeric(10,0) | → [C_PROJECTISSUE](../../../source/data-model/c/c_projectissue.md) |  | Project Issues (Material, Labor) |
| `issotrx` | Sales Transaction | character(1) |  | yes | This is a Sales Transaction; default `'Y'::bpchar` |
| `amt` | Amount | numeric |  | yes | Amount; default `0` |
| `qty` | Quantity | numeric |  | yes | Quantity; default `0` |
| `deltaamt` | Delta Amount | numeric |  |  | Difference Amount; default `0` |
| `deltaqty` | Delta Quantity | numeric |  |  | Quantity Difference; default `0` |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `processed` | Processed | character(1) |  | yes | The document has been processed; default `'N'::bpchar` |
| `pp_cost_collector_id` | Manufacturing Cost Collector | numeric(10,0) | → [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) |  | Manufacturing Cost Collector |
| `currentcostprice` | Current Cost Price | numeric |  |  | The currently used cost price |
| `currentqty` | Current Quantity | numeric |  |  | Current Quantity |
| `cumulatedamt` | Accumulated Amt | numeric |  |  | Total Amount |
| `cumulatedqty` | Accumulated Qty | numeric |  |  | Total Quantity |
| `m_costdetail_uu` | M_CostDetail_UU | character varying(36) |  |  | M_CostDetail_UU; default `NULL::character varying` |
| `m_matchinv_id` | Match Invoice | numeric(10,0) | → [M_MATCHINV](../../../source/data-model/m/m_matchinv.md) |  | Match Shipment/Receipt to Invoice; default `NULL::numeric` |

values is given for 3 of 33 rows only: `isactive` (`Y` yes, `N` no); `issotrx` (`Y` yes, `N` no); `processed` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `m_costdetail.m_costdetail_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_costdetail.m_costdetail_issotrx_check` | `issotrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_costdetail.m_costdetail_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 15 rows).

| table | columns |
|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | m_costdetail.ad_client_id → ad_client.ad_client_id |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | m_costdetail.ad_org_id → ad_org.ad_org_id |
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | m_costdetail.c_acctschema_id → c_acctschema.c_acctschema_id |
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | m_costdetail.c_invoiceline_id → c_invoiceline.c_invoiceline_id |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | m_costdetail.c_orderline_id → c_orderline.c_orderline_id |
| [C_PROJECTISSUE](../../../source/data-model/c/c_projectissue.md) | m_costdetail.c_projectissue_id → c_projectissue.c_projectissue_id |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | m_costdetail.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id |
| [M_COSTELEMENT](../../../source/data-model/m/m_costelement.md) | m_costdetail.m_costelement_id → m_costelement.m_costelement_id |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | m_costdetail.m_inoutline_id → m_inoutline.m_inoutline_id |
| [M_INVENTORYLINE](../../../source/data-model/m/m_inventoryline.md) | m_costdetail.m_inventoryline_id → m_inventoryline.m_inventoryline_id |
| [M_MATCHINV](../../../source/data-model/m/m_matchinv.md) | m_costdetail.m_matchinv_id → m_matchinv.m_matchinv_id |
| [M_MOVEMENTLINE](../../../source/data-model/m/m_movementline.md) | m_costdetail.m_movementline_id → m_movementline.m_movementline_id |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_costdetail.m_product_id → m_product.m_product_id |
| [M_PRODUCTIONLINE](../../../source/data-model/m/m_productionline.md) | m_costdetail.m_productionline_id → m_productionline.m_productionline_id |
| [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) | m_costdetail.pp_cost_collector_id → pp_cost_collector.pp_cost_collector_id |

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

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read |
| routine | `m_costmovement_v` | read |
| routine | `rv_costdetail` | read |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_costdetail.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
