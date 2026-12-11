---
title: "QM_SPECIFICATION"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.473970
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# QM_SPECIFICATION

Area [QM](../../../source/data-model/qm/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_QM_Specification`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `qm_specification_id` | numeric(10,0) | PK | yes | Quality Specification |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `value` | character varying(40) |  |  | Search Key |  |  |  |
| `name` | character varying(60) |  |  | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `m_product_id` | numeric(10,0) |  | yes | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `pp_product_bom_id` | numeric(10,0) |  |  | BOM &amp; Formula | [PP_PRODUCT_BOM](../../../source/data-model/pp/pp_product_bom.md) |  |  |
| `ad_workflow_id` | numeric(10,0) |  |  | Workflow | [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) |  |  |
| `m_attributeset_id` | numeric(10,0) |  | yes | Attribute Set | [M_ATTRIBUTESET](../../../source/data-model/m/m_attributeset.md) |  |  |
| `validfrom` | timestamp without time zone |  |  | Valid from |  |  |  |
| `validto` | timestamp without time zone |  |  | Valid to |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `qm_specification_uu` | character varying(36) |  |  | QM_Specification_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `qm_specification.qm_specification_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | qm_specification.ad_workflow_id → ad_workflow.ad_workflow_id | NO ACTION |
| [M_ATTRIBUTESET](../../../source/data-model/m/m_attributeset.md) | qm_specification.m_attributeset_id → m_attributeset.m_attributeset_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | qm_specification.m_product_id → m_product.m_product_id | NO ACTION |
| [PP_PRODUCT_BOM](../../../source/data-model/pp/pp_product_bom.md) | qm_specification.pp_product_bom_id → pp_product_bom.pp_product_bom_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [QM_SPECIFICATIONLINE](../../../source/data-model/qm/qm_specificationline.md) | qm_specificationline.qm_specification_id → qm_specification.qm_specification_id | NO ACTION |

```mermaid
erDiagram
  AD_WORKFLOW ||--o{ QM_SPECIFICATION : ""
  M_ATTRIBUTESET ||--o{ QM_SPECIFICATION : ""
  M_PRODUCT ||--o{ QM_SPECIFICATION : ""
  PP_PRODUCT_BOM ||--o{ QM_SPECIFICATION : ""
  QM_SPECIFICATION ||--o{ QM_SPECIFICATIONLINE : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

30 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.qm_specification.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
