---
title: "QM_SPECIFICATION"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.798b1b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# QM_SPECIFICATION

Area [QM](../../../source/data-model/qm/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_QM_Specification`, access level 3 - Client - Org.

## Columns

18 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `qm_specification_id` | Quality Specification | numeric(10,0) | PK | yes | Quality Specification |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `value` | Search Key | character varying(40) |  |  | Search key for the record in the format required - must be unique |
| `name` | Name | character varying(60) |  |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) | yes | Product, Service, Item |
| `pp_product_bom_id` | BOM &amp; Formula | numeric(10,0) | → [PP_PRODUCT_BOM](../../../source/data-model/pp/pp_product_bom.md) |  | BOM &amp; Formula |
| `ad_workflow_id` | Workflow | numeric(10,0) | → [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) |  | Workflow or combination of tasks |
| `m_attributeset_id` | Attribute Set | numeric(10,0) | → [M_ATTRIBUTESET](../../../source/data-model/m/m_attributeset.md) | yes | Product Attribute Set |
| `validfrom` | Valid from | timestamp without time zone |  |  | Valid from including this date (first day) |
| `validto` | Valid to | timestamp without time zone |  |  | Valid to including this date (last day) |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `qm_specification_uu` | QM_Specification_UU | character varying(36) |  |  | QM_Specification_UU; default `NULL::character varying` |

values is given for 1 of 18 rows only: `isactive` (`Y` yes, `N` no).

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.qm_specification.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
