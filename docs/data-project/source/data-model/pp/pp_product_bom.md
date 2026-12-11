---
title: "PP_PRODUCT_BOM"
order: 18
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.375b08
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# PP_PRODUCT_BOM

Area [PP](../../../source/data-model/pp/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_PP_Product_BOM`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `value` | character varying(80) |  | yes | Search Key |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `documentno` | character varying(22) |  |  |  |  |  |  |
| `revision` | character varying(10) |  |  | Revision |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `copyfrom` | character(1) |  |  | Copy From |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `m_changenotice_id` | numeric(10,0) |  |  | Change Notice | [M_CHANGENOTICE](../../../source/data-model/m/m_changenotice.md) |  |  |
| `m_product_id` | numeric(10,0) |  | yes | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `pp_product_bom_id` | numeric(10,0) | PK | yes | BOM &amp; Formula |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `validfrom` | timestamp without time zone |  |  | Valid from |  |  |  |
| `validto` | timestamp without time zone |  |  | Valid to |  |  |  |
| `m_attributesetinstance_id` | numeric(10,0) |  |  | Attribute Set Instance | [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `bomtype` | character(1) |  |  | BOM Type |  |  |  |
| `bomuse` | character(1) |  |  | BOM Use |  |  |  |
| `c_uom_id` | numeric(10,0) |  |  | UOM | [C_UOM](../../../source/data-model/c/c_uom.md) |  |  |
| `pp_product_bom_uu` | character varying(36) |  |  | PP_Product_BOM_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| table | columns | on delete |
|---|---|---|
| `I_PRODUCTPLANNING` | i_productplanning.pp_product_bom_id → pp_product_bom.pp_product_bom_id | NO ACTION |
| [M_CHANGEREQUEST](../../../source/data-model/m/m_changerequest.md) | m_changerequest.pp_product_bom_id → pp_product_bom.pp_product_bom_id | NO ACTION |
| [M_PRODUCTION](../../../source/data-model/m/m_production.md) | m_production.pp_product_bom_id → pp_product_bom.pp_product_bom_id | NO ACTION |
| [PP_ORDER](../../../source/data-model/pp/pp_order.md) | pp_order.pp_product_bom_id → pp_product_bom.pp_product_bom_id | NO ACTION |
| [PP_PRODUCT_BOMLINE](../../../source/data-model/pp/pp_product_bomline.md) | pp_product_bomline.pp_product_bom_id → pp_product_bom.pp_product_bom_id | NO ACTION |
| [PP_PRODUCT_BOM_TRL](../../../source/data-model/pp/pp_product_bom_trl.md) | pp_product_bom_trl.pp_product_bom_id → pp_product_bom.pp_product_bom_id | NO ACTION |
| [PP_PRODUCT_PLANNING](../../../source/data-model/pp/pp_product_planning.md) | pp_product_planning.pp_product_bom_id → pp_product_bom.pp_product_bom_id | NO ACTION |
| [QM_SPECIFICATION](../../../source/data-model/qm/qm_specification.md) | qm_specification.pp_product_bom_id → pp_product_bom.pp_product_bom_id | NO ACTION |
| [R_GROUP](../../../source/data-model/r/r_group.md) | r_group.pp_product_bom_id → pp_product_bom.pp_product_bom_id | NO ACTION |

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
| component | `org.adempiere.base.process` | read |  |  |
| routine | [Bomqtyonhand](../../../source/logic/bomqtyonhand.md) | read |  |  |
| routine | [BomqtyonhandASI](../../../source/logic/bomqtyonhandasi.md) | read |  |  |
| routine | [Bomqtyordered](../../../source/logic/bomqtyordered.md) | read |  |  |
| routine | [BomqtyorderedASI](../../../source/logic/bomqtyorderedasi.md) | read |  |  |
| routine | [Bomqtyreserved](../../../source/logic/bomqtyreserved.md) | read |  |  |
| routine | [BomqtyreservedASI](../../../source/logic/bomqtyreservedasi.md) | read |  |  |
| routine | `c_invoice_linetax_v` | read |  |  |
| routine | `c_invoice_linetax_vt` | read |  |  |
| routine | `c_order_linetax_v` | read |  |  |
| routine | `c_order_linetax_vt` | read |  |  |
| routine | `m_inout_line_v` | read |  |  |
| routine | `m_inout_line_vt` | read |  |  |
| routine | `m_product_bom` | read |  |  |
| routine | `pp_product_bom_header_v` | read |  |  |
| routine | `pp_product_bom_header_vt` | read |  |  |
| routine | `rv_m_product_whereused_v` | read |  |  |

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

## Notes

<!-- ekos:manual id="table.pp_product_bom.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
