---
title: "PP_ORDER_BOM"
order: 5
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.850c32
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# PP_ORDER_BOM

Area [PP](../../../source/data-model/pp/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_PP_Order_BOM`, access level 3 - Client - Org.

## Columns

26 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `bomtype` | BOM Type | character(1) |  |  | `A` Current Active, `C` Product Configure, `F` Future, [6 more](#codes) | Type of BOM |
| `bomuse` | BOM Use | character(1) |  |  | `A` Master, `E` Engineering, `M` Manufacturing, [2 more](#codes) | The use of the Bill of Material |
| `c_uom_id` | UOM | numeric(10,0) | → [C_UOM](../../../source/data-model/c/c_uom.md) | yes |  | Unit of Measure |
| `copyfrom` | Copy From | character(1) |  |  |  | Copy From Record |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `documentno` | Document No | character varying(20) |  |  |  | Document sequence number of the document |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `m_attributesetinstance_id` | Attribute Set Instance | numeric(10,0) | → [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  | Product Attribute Set Instance |
| `m_changenotice_id` | Change Notice | numeric(10,0) | → [M_CHANGENOTICE](../../../source/data-model/m/m_changenotice.md) |  |  | Bill of Materials (Engineering) Change Notice (Version) |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) | yes |  | Product, Service, Item |
| `pp_order_bom_id` | Manufacturing Order BOM | numeric(10,0) | PK | yes |  | Manufacturing Order BOM |
| `pp_order_id` | Manufacturing Order | numeric(10,0) | → [PP_ORDER](../../../source/data-model/pp/pp_order.md) | yes |  | Manufacturing Order |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `revision` | Revision | character varying(10) |  |  |  | Revision |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `validfrom` | Valid from | timestamp without time zone |  | yes |  | Valid from including this date (first day) |
| `validto` | Valid to | timestamp without time zone |  |  |  | Valid to including this date (last day) |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `value` | Search Key | character varying(80) |  | yes |  | Search key for the record in the format required - must be unique |
| `pp_order_bom_uu` | PP_Order_BOM_UU | character varying(36) |  |  |  | PP_Order_BOM_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `pp_order_bom.pp_order_bom_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_UOM](../../../source/data-model/c/c_uom.md) | pp_order_bom.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | pp_order_bom.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_CHANGENOTICE](../../../source/data-model/m/m_changenotice.md) | pp_order_bom.m_changenotice_id → m_changenotice.m_changenotice_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | pp_order_bom.m_product_id → m_product.m_product_id | NO ACTION |
| [PP_ORDER](../../../source/data-model/pp/pp_order.md) | pp_order_bom.pp_order_id → pp_order.pp_order_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [PP_ORDER_BOMLINE](../../../source/data-model/pp/pp_order_bomline.md) | pp_order_bomline.pp_order_bom_id → pp_order_bom.pp_order_bom_id | NO ACTION |
| [PP_ORDER_BOM_TRL](../../../source/data-model/pp/pp_order_bom_trl.md) | pp_order_bom_trl.pp_order_bom_id → pp_order_bom.pp_order_bom_id | NO ACTION |

```mermaid
erDiagram
  C_UOM ||--o{ PP_ORDER_BOM : ""
  M_ATTRIBUTESETINSTANCE ||--o{ PP_ORDER_BOM : ""
  M_CHANGENOTICE ||--o{ PP_ORDER_BOM : ""
  M_PRODUCT ||--o{ PP_ORDER_BOM : ""
  PP_ORDER ||--o{ PP_ORDER_BOM : ""
  PP_ORDER_BOM ||--o{ PP_ORDER_BOMLINE : ""
  PP_ORDER_BOM ||--o{ PP_ORDER_BOM_TRL : ""
```

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `BOMTYPE` | `A` | Current Active |
| `BOMTYPE` | `C` | Product Configure |
| `BOMTYPE` | `F` | Future |
| `BOMTYPE` | `K` | Make-To-Kit |
| `BOMTYPE` | `M` | Maintenance |
| `BOMTYPE` | `O` | Make-To-Order |
| `BOMTYPE` | `P` | Previous |
| `BOMTYPE` | `R` | Repair |
| `BOMTYPE` | `S` | Previous, Spare |
| `BOMUSE` | `A` | Master |
| `BOMUSE` | `E` | Engineering |
| `BOMUSE` | `M` | Manufacturing |
| `BOMUSE` | `P` | Planning |
| `BOMUSE` | `Q` | Quality |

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
| routine | `pp_order_bom_header_v` | read |  |  |
| routine | `pp_order_bom_header_vt` | read |  |  |

## Schema history

45 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.pp_order_bom.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
