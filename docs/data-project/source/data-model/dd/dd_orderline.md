---
title: "DD_ORDERLINE"
order: 4
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.5dd682
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# DD_ORDERLINE

Area [DD](../../../source/data-model/dd/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_DD_OrderLine`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `line` | numeric(10,0) |  | yes | Line No |  |  |  |
| `qtyintransit` | numeric |  |  | Qty In Transit |  |  |  |
| `qtyordered` | numeric |  | yes | Ordered Quantity |  |  |  |
| `m_product_id` | numeric(10,0) |  |  | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `dd_order_id` | numeric(10,0) |  | yes | Distribution Order | [DD_ORDER](../../../source/data-model/dd/dd_order.md) |  |  |
| `c_charge_id` | numeric(10,0) |  |  | Charge | [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  |
| `c_project_id` | numeric(10,0) |  |  | Project | [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  |
| `c_uom_id` | numeric(10,0) |  | yes | UOM | [C_UOM](../../../source/data-model/c/c_uom.md) |  |  |
| `confirmedqty` | numeric |  |  | Confirmed Quantity |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `dd_orderline_id` | numeric(10,0) | PK | yes | Distribution Order Line |  |  |  |
| `datedelivered` | timestamp without time zone |  |  | Date Delivered |  |  |  |
| `dateordered` | timestamp without time zone |  |  | Date Ordered |  |  |  |
| `datepromised` | timestamp without time zone |  |  | Date Promised |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `freightamt` | numeric |  |  | Freight Amount |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `isdescription` | character(1) |  | yes | Description Only |  |  |  |
| `isinvoiced` | character(1) |  | yes | Invoiced |  |  |  |
| `linenetamt` | numeric |  |  | Line Amount |  |  |  |
| `m_attributesetinstanceto_id` | numeric(10,0) |  |  | Attribute Set Instance To | [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  |
| `m_attributesetinstance_id` | numeric(10,0) |  |  | Attribute Set Instance | [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  |
| `m_locatorto_id` | numeric(10,0) |  | yes | Locator To | [M_LOCATOR](../../../source/data-model/m/m_locator.md) |  |  |
| `m_locator_id` | numeric(10,0) |  | yes | Locator | [M_LOCATOR](../../../source/data-model/m/m_locator.md) |  |  |
| `pickedqty` | numeric |  |  | Picked Quantity |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `qtydelivered` | numeric |  |  | Delivered Quantity |  |  |  |
| `qtyentered` | numeric |  | yes | Quantity |  |  |  |
| `qtyreserved` | numeric |  |  | Reserved Quantity |  |  |  |
| `scrappedqty` | numeric |  |  | Scrapped Quantity |  |  |  |
| `targetqty` | numeric |  |  | Target Quantity |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `user1_id` | numeric(10,0) |  |  | User Element List 1 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `user2_id` | numeric(10,0) |  |  | User Element List 2 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `ad_orgtrx_id` | numeric(10,0) |  |  | Trx Organization |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `c_activity_id` | numeric(10,0) |  |  | Activity | [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  |
| `c_campaign_id` | numeric(10,0) |  |  | Campaign | [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  |
| `m_shipper_id` | numeric(10,0) |  |  | Shipper | [M_SHIPPER](../../../source/data-model/m/m_shipper.md) |  |  |
| `dd_orderline_uu` | character varying(36) |  |  | DD_OrderLine_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `dd_orderline.dd_orderline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `dd_orderline.dd_orderline_isdescription_check` | `isdescription = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `dd_orderline.dd_orderline_isinvoiced_check` | `isinvoiced = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `dd_orderline.dd_orderline_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | dd_orderline.ad_orgtrx_id → ad_org.ad_org_id | NO ACTION |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | dd_orderline.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | dd_orderline.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | dd_orderline.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | dd_orderline.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | dd_orderline.c_project_id → c_project.c_project_id | NO ACTION |
| [C_UOM](../../../source/data-model/c/c_uom.md) | dd_orderline.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [DD_ORDER](../../../source/data-model/dd/dd_order.md) | dd_orderline.dd_order_id → dd_order.dd_order_id | NO ACTION |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | dd_orderline.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_LOCATOR](../../../source/data-model/m/m_locator.md) | dd_orderline.m_locator_id → m_locator.m_locator_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | dd_orderline.m_product_id → m_product.m_product_id | NO ACTION |
| [M_SHIPPER](../../../source/data-model/m/m_shipper.md) | dd_orderline.m_shipper_id → m_shipper.m_shipper_id | NO ACTION |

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

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| routine | `m_movement_candidate_v` | read |  |  |
| routine | `rv_dd_orderdetail` | read |  |  |

## Schema history

46 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.dd_orderline.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
