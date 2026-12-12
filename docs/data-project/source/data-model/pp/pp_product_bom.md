---
title: "PP_PRODUCT_BOM"
order: 18
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.678b7b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# PP_PRODUCT_BOM

Area [PP](../../../source/data-model/pp/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_PP_Product_BOM`, access level 3 - Client - Org.

## Columns

25 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `value` | Search Key | character varying(80) |  | yes |  | Search key for the record in the format required - must be unique |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `documentno` |  | character varying(22) |  |  |  |  |
| `revision` | Revision | character varying(10) |  |  |  | Revision |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `copyfrom` | Copy From | character(1) |  |  |  | Copy From Record |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `m_changenotice_id` | Change Notice | numeric(10,0) | → [M_CHANGENOTICE](../../../source/data-model/m/m_changenotice.md) |  |  | Bill of Materials (Engineering) Change Notice (Version) |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) | yes |  | Product, Service, Item |
| `pp_product_bom_id` | BOM &amp; Formula | numeric(10,0) | PK | yes |  | BOM &amp; Formula |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `validfrom` | Valid from | timestamp without time zone |  |  |  | Valid from including this date (first day) |
| `validto` | Valid to | timestamp without time zone |  |  |  | Valid to including this date (last day) |
| `m_attributesetinstance_id` | Attribute Set Instance | numeric(10,0) | → [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  | Product Attribute Set Instance |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `bomtype` | BOM Type | character(1) |  |  | `A` Current Active, `C` Product Configure, `F` Future, [6 more](#codes) | Type of BOM; default `'A'::bpchar` |
| `bomuse` | BOM Use | character(1) |  |  | `A` Master, `E` Engineering, `M` Manufacturing, [2 more](#codes) | The use of the Bill of Material; default `'M'::bpchar` |
| `c_uom_id` | UOM | numeric(10,0) | → [C_UOM](../../../source/data-model/c/c_uom.md) |  |  | Unit of Measure |
| `pp_product_bom_uu` | PP_Product_BOM_UU | character varying(36) |  |  |  | PP_Product_BOM_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `pp_product_bom.pp_product_bom_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_UOM](../../../source/data-model/c/c_uom.md) | pp_product_bom.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | pp_product_bom.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_CHANGENOTICE](../../../source/data-model/m/m_changenotice.md) | pp_product_bom.m_changenotice_id → m_changenotice.m_changenotice_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | pp_product_bom.m_product_id → m_product.m_product_id | NO ACTION |

**Declared — referenced by**

on delete: NO ACTION (all 9 rows).

| table | columns |
|---|---|
| `I_PRODUCTPLANNING` | i_productplanning.pp_product_bom_id → pp_product_bom.pp_product_bom_id |
| [M_CHANGEREQUEST](../../../source/data-model/m/m_changerequest.md) | m_changerequest.pp_product_bom_id → pp_product_bom.pp_product_bom_id |
| [M_PRODUCTION](../../../source/data-model/m/m_production.md) | m_production.pp_product_bom_id → pp_product_bom.pp_product_bom_id |
| [PP_ORDER](../../../source/data-model/pp/pp_order.md) | pp_order.pp_product_bom_id → pp_product_bom.pp_product_bom_id |
| [PP_PRODUCT_BOMLINE](../../../source/data-model/pp/pp_product_bomline.md) | pp_product_bomline.pp_product_bom_id → pp_product_bom.pp_product_bom_id |
| [PP_PRODUCT_BOM_TRL](../../../source/data-model/pp/pp_product_bom_trl.md) | pp_product_bom_trl.pp_product_bom_id → pp_product_bom.pp_product_bom_id |
| [PP_PRODUCT_PLANNING](../../../source/data-model/pp/pp_product_planning.md) | pp_product_planning.pp_product_bom_id → pp_product_bom.pp_product_bom_id |
| [QM_SPECIFICATION](../../../source/data-model/qm/qm_specification.md) | qm_specification.pp_product_bom_id → pp_product_bom.pp_product_bom_id |
| [R_GROUP](../../../source/data-model/r/r_group.md) | r_group.pp_product_bom_id → pp_product_bom.pp_product_bom_id |

```mermaid
erDiagram
  C_UOM ||--o{ PP_PRODUCT_BOM : ""
  M_ATTRIBUTESETINSTANCE ||--o{ PP_PRODUCT_BOM : ""
  M_CHANGENOTICE ||--o{ PP_PRODUCT_BOM : ""
  M_PRODUCT ||--o{ PP_PRODUCT_BOM : ""
  PP_PRODUCT_BOM ||--o{ I_PRODUCTPLANNING : ""
  PP_PRODUCT_BOM ||--o{ M_CHANGEREQUEST : ""
  PP_PRODUCT_BOM ||--o{ M_PRODUCTION : ""
  PP_PRODUCT_BOM ||--o{ PP_ORDER : ""
  PP_PRODUCT_BOM ||--o{ PP_PRODUCT_BOMLINE : ""
  PP_PRODUCT_BOM ||--o{ PP_PRODUCT_BOM_TRL : ""
  PP_PRODUCT_BOM ||--o{ PP_PRODUCT_PLANNING : ""
  PP_PRODUCT_BOM ||--o{ QM_SPECIFICATION : ""
  PP_PRODUCT_BOM ||--o{ R_GROUP : ""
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

declared: read (all 18 rows).

| actor | name |
|---|---|
| component | `org.adempiere.base` |
| component | `org.adempiere.base.process` |
| routine | [Bomqtyonhand](../../../source/logic/bomqtyonhand.md) |
| routine | [BomqtyonhandASI](../../../source/logic/bomqtyonhandasi.md) |
| routine | [Bomqtyordered](../../../source/logic/bomqtyordered.md) |
| routine | [BomqtyorderedASI](../../../source/logic/bomqtyorderedasi.md) |
| routine | [Bomqtyreserved](../../../source/logic/bomqtyreserved.md) |
| routine | [BomqtyreservedASI](../../../source/logic/bomqtyreservedasi.md) |
| routine | `c_invoice_linetax_v` |
| routine | `c_invoice_linetax_vt` |
| routine | `c_order_linetax_v` |
| routine | `c_order_linetax_vt` |
| routine | `m_inout_line_v` |
| routine | `m_inout_line_vt` |
| routine | `m_product_bom` |
| routine | `pp_product_bom_header_v` |
| routine | `pp_product_bom_header_vt` |
| routine | `rv_m_product_whereused_v` |

## Schema history

50 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-04-03T14:29 | iD11 | `create_index` |  | IDEMPIERE-6086 |
| 2024-04-03T14:29 | iD11 | `create_index` |  | IDEMPIERE-6086 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-09-29T16:00 | i8.2z | `modify_column` | ValidFrom | IDEMPIERE-1250 |
| 2021-09-29T16:00 | i8.2z | `modify_column` | ValidFrom | IDEMPIERE-1250 |
| 2021-09-29T16:00 | i8.2z | `modify_column` | ValidFrom | IDEMPIERE-1250 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.pp_product_bom.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
