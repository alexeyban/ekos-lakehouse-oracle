---
title: "DD_ORDERLINE"
order: 4
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.eff75f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# DD_ORDERLINE

Area [DD](../../../source/data-model/dd/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_DD_OrderLine`, access level 1 - Org.

## Columns

43 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `line` | Line No | numeric(10,0) |  | yes | Unique line for this document |
| `qtyintransit` | Qty In Transit | numeric |  |  | Qty In Transit |
| `qtyordered` | Ordered Quantity | numeric |  | yes | Ordered Quantity |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  | Product, Service, Item |
| `dd_order_id` | Distribution Order | numeric(10,0) | → [DD_ORDER](../../../source/data-model/dd/dd_order.md) | yes | Distribution Order |
| `c_charge_id` | Charge | numeric(10,0) | → [C_CHARGE](../../../source/data-model/c/c_charge.md) |  | Additional document charges |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  | Financial Project |
| `c_uom_id` | UOM | numeric(10,0) | → [C_UOM](../../../source/data-model/c/c_uom.md) | yes | Unit of Measure |
| `confirmedqty` | Confirmed Quantity | numeric |  |  | Confirmation of a received quantity |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `dd_orderline_id` | Distribution Order Line | numeric(10,0) | PK | yes | Distribution Order Line |
| `datedelivered` | Date Delivered | timestamp without time zone |  |  | Date when the product was delivered |
| `dateordered` | Date Ordered | timestamp without time zone |  |  | Date of Order |
| `datepromised` | Date Promised | timestamp without time zone |  |  | Date Order was promised |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `freightamt` | Freight Amount | numeric |  |  | Freight Amount |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `isdescription` | Description Only | character(1) |  | yes | if true, the line is just description and no transaction; default `'N'::bpchar` |
| `isinvoiced` | Invoiced | character(1) |  | yes | Is this invoiced? |
| `linenetamt` | Line Amount | numeric |  |  | Line Extended Amount (Quantity * Actual Price) without Freight and Charges |
| `m_attributesetinstanceto_id` | Attribute Set Instance To | numeric(10,0) | → [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) (code) |  | Target Product Attribute Set Instance |
| `m_attributesetinstance_id` | Attribute Set Instance | numeric(10,0) | → [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  | Product Attribute Set Instance |
| `m_locatorto_id` | Locator To | numeric(10,0) | → [M_LOCATOR](../../../source/data-model/m/m_locator.md) (code) | yes | Location inventory is moved to |
| `m_locator_id` | Locator | numeric(10,0) | → [M_LOCATOR](../../../source/data-model/m/m_locator.md) | yes | Warehouse Locator |
| `pickedqty` | Picked Quantity | numeric |  |  | Picked Quantity |
| `processed` | Processed | character(1) |  | yes | The document has been processed |
| `qtydelivered` | Delivered Quantity | numeric |  |  | Delivered Quantity |
| `qtyentered` | Quantity | numeric |  | yes | The Quantity Entered is based on the selected UoM |
| `qtyreserved` | Reserved Quantity | numeric |  |  | Reserved Quantity |
| `scrappedqty` | Scrapped Quantity | numeric |  |  | The Quantity scrapped due to QA issues; default `(0)::numeric` |
| `targetqty` | Target Quantity | numeric |  |  | Target Movement Quantity |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `user1_id` | User Element List 1 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  | User defined list element #1 |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `user2_id` | User Element List 2 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) (code) |  | User defined list element #2 |
| `ad_orgtrx_id` | Trx Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) |  | Performing or initiating organization |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  | Business Activity |
| `c_campaign_id` | Campaign | numeric(10,0) | → [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  | Marketing Campaign |
| `m_shipper_id` | Shipper | numeric(10,0) | → [M_SHIPPER](../../../source/data-model/m/m_shipper.md) |  | Method or manner of product delivery; default `NULL::numeric` |
| `dd_orderline_uu` | DD_OrderLine_UU | character varying(36) |  |  | DD_OrderLine_UU; default `NULL::character varying` |

values is given for 4 of 43 rows only: `isactive` (`Y` yes, `N` no); `isdescription` (`Y` yes, `N` no); `isinvoiced` (`Y` yes, `N` no); `processed` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `dd_orderline.dd_orderline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `dd_orderline.dd_orderline_isdescription_check` | `isdescription = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `dd_orderline.dd_orderline_isinvoiced_check` | `isinvoiced = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `dd_orderline.dd_orderline_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 12 rows).

| table | columns |
|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | dd_orderline.ad_orgtrx_id → ad_org.ad_org_id |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | dd_orderline.c_activity_id → c_activity.c_activity_id |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | dd_orderline.c_campaign_id → c_campaign.c_campaign_id |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | dd_orderline.c_charge_id → c_charge.c_charge_id |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | dd_orderline.user1_id → c_elementvalue.c_elementvalue_id |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | dd_orderline.c_project_id → c_project.c_project_id |
| [C_UOM](../../../source/data-model/c/c_uom.md) | dd_orderline.c_uom_id → c_uom.c_uom_id |
| [DD_ORDER](../../../source/data-model/dd/dd_order.md) | dd_orderline.dd_order_id → dd_order.dd_order_id |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | dd_orderline.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id |
| [M_LOCATOR](../../../source/data-model/m/m_locator.md) | dd_orderline.m_locator_id → m_locator.m_locator_id |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | dd_orderline.m_product_id → m_product.m_product_id |
| [M_SHIPPER](../../../source/data-model/m/m_shipper.md) | dd_orderline.m_shipper_id → m_shipper.m_shipper_id |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [M_MOVEMENTLINE](../../../source/data-model/m/m_movementline.md) | m_movementline.dd_orderline_id → dd_orderline.dd_orderline_id | NO ACTION |
| [PP_MRP](../../../source/data-model/pp/pp_mrp.md) | pp_mrp.dd_orderline_id → dd_orderline.dd_orderline_id | NO ACTION |

```mermaid
erDiagram
  AD_ORG ||--o{ DD_ORDERLINE : ""
  C_ACTIVITY ||--o{ DD_ORDERLINE : ""
  C_CAMPAIGN ||--o{ DD_ORDERLINE : ""
  C_CHARGE ||--o{ DD_ORDERLINE : ""
  C_ELEMENTVALUE ||--o{ DD_ORDERLINE : ""
  C_PROJECT ||--o{ DD_ORDERLINE : ""
  C_UOM ||--o{ DD_ORDERLINE : ""
  DD_ORDER ||--o{ DD_ORDERLINE : ""
  DD_ORDERLINE ||--o{ M_MOVEMENTLINE : ""
  DD_ORDERLINE ||--o{ PP_MRP : ""
  M_ATTRIBUTESETINSTANCE ||--o{ DD_ORDERLINE : ""
  M_LOCATOR ||--o{ DD_ORDERLINE : ""
  M_PRODUCT ||--o{ DD_ORDERLINE : ""
  M_SHIPPER ||--o{ DD_ORDERLINE : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| component | `org.adempiere.base.process` | read |
| routine | `m_movement_candidate_v` | read |
| routine | `rv_dd_orderdetail` | read |

## Schema history

46 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.dd_orderline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
