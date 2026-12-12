---
title: "Data dictionary — QM"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-DICT
purpose: "Every source column with its business name, meaning and allowed values."
owner: "Data Steward"
status: generated
version: 2.b1886d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Data dictionary — QM

Every column of area **QM**. Allowed values come from code lists, the application model's yes/no columns, check constraints and references; no value is ever read from a row.

| table | column | type | nullable | logical type | business name | description | allowed values |
|---|---|---|---|---|---|---|---|
| [QM_SPECIFICATION](../../source/data-model/qm/qm_specification.md) | `qm_specification_id` | numeric(10,0) | no | identifier | Quality Specification | Quality Specification |  |
| [QM_SPECIFICATION](../../source/data-model/qm/qm_specification.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [QM_SPECIFICATION](../../source/data-model/qm/qm_specification.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [QM_SPECIFICATION](../../source/data-model/qm/qm_specification.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [QM_SPECIFICATION](../../source/data-model/qm/qm_specification.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [QM_SPECIFICATION](../../source/data-model/qm/qm_specification.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [QM_SPECIFICATION](../../source/data-model/qm/qm_specification.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [QM_SPECIFICATION](../../source/data-model/qm/qm_specification.md) | `value` | character varying(40) | yes | text | Search Key | Search key for the record in the format required - must be unique |  |
| [QM_SPECIFICATION](../../source/data-model/qm/qm_specification.md) | `name` | character varying(60) | yes | text | Name | Alphanumeric identifier of the entity |  |
| [QM_SPECIFICATION](../../source/data-model/qm/qm_specification.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [QM_SPECIFICATION](../../source/data-model/qm/qm_specification.md) | `m_product_id` | numeric(10,0) | no | identifier | Product | Product, Service, Item | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [QM_SPECIFICATION](../../source/data-model/qm/qm_specification.md) | `pp_product_bom_id` | numeric(10,0) | yes | identifier | BOM &amp; Formula | BOM &amp; Formula | → [PP_PRODUCT_BOM](../../source/data-model/pp/pp_product_bom.md) |
| [QM_SPECIFICATION](../../source/data-model/qm/qm_specification.md) | `ad_workflow_id` | numeric(10,0) | yes | identifier | Workflow | Workflow or combination of tasks | → [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) |
| [QM_SPECIFICATION](../../source/data-model/qm/qm_specification.md) | `m_attributeset_id` | numeric(10,0) | no | identifier | Attribute Set | Product Attribute Set | → [M_ATTRIBUTESET](../../source/data-model/m/m_attributeset.md) |
| [QM_SPECIFICATION](../../source/data-model/qm/qm_specification.md) | `validfrom` | timestamp without time zone | yes | timestamp | Valid from | Valid from including this date (first day) |  |
| [QM_SPECIFICATION](../../source/data-model/qm/qm_specification.md) | `validto` | timestamp without time zone | yes | timestamp | Valid to | Valid to including this date (last day) |  |
| [QM_SPECIFICATION](../../source/data-model/qm/qm_specification.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [QM_SPECIFICATION](../../source/data-model/qm/qm_specification.md) | `qm_specification_uu` | character varying(36) | yes | text | QM_Specification_UU | QM_Specification_UU |  |
| [QM_SPECIFICATIONLINE](../../source/data-model/qm/qm_specificationline.md) | `qm_specificationline_id` | numeric(10,0) | no | identifier | QM Specification Line | QM Specification Line |  |
| [QM_SPECIFICATIONLINE](../../source/data-model/qm/qm_specificationline.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [QM_SPECIFICATIONLINE](../../source/data-model/qm/qm_specificationline.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [QM_SPECIFICATIONLINE](../../source/data-model/qm/qm_specificationline.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [QM_SPECIFICATIONLINE](../../source/data-model/qm/qm_specificationline.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [QM_SPECIFICATIONLINE](../../source/data-model/qm/qm_specificationline.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [QM_SPECIFICATIONLINE](../../source/data-model/qm/qm_specificationline.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [QM_SPECIFICATIONLINE](../../source/data-model/qm/qm_specificationline.md) | `seqno` | numeric(10,0) | yes | number | Sequence | Method of ordering records; lowest number comes first |  |
| [QM_SPECIFICATIONLINE](../../source/data-model/qm/qm_specificationline.md) | `m_attribute_id` | numeric(10,0) | no | identifier | Attribute | Product Attribute | → [M_ATTRIBUTE](../../source/data-model/m/m_attribute.md) |
| [QM_SPECIFICATIONLINE](../../source/data-model/qm/qm_specificationline.md) | `validfrom` | character varying(22) | yes | text | Valid from | Valid from including this date (first day) |  |
| [QM_SPECIFICATIONLINE](../../source/data-model/qm/qm_specificationline.md) | `validto` | timestamp without time zone | yes | timestamp | Valid to | Valid to including this date (last day) |  |
| [QM_SPECIFICATIONLINE](../../source/data-model/qm/qm_specificationline.md) | `andor` | character(1) | no | code | And/Or | Logical operation: AND or OR | `A` = And; `O` = Or |
| [QM_SPECIFICATIONLINE](../../source/data-model/qm/qm_specificationline.md) | `value` | character varying(40) | yes | text | Search Key | Search key for the record in the format required - must be unique |  |
| [QM_SPECIFICATIONLINE](../../source/data-model/qm/qm_specificationline.md) | `operation` | character(2) | no | code | Operation | Compare Operation | `!=` = !=; `<<` = &lt;; `<=` = &lt;=; `==` = =; `>=` = &gt;=; `>>` = &gt;; `AB` = \|&lt;x&gt;\|; `SQ` = sql; [and 1 more](../../source/data-model/qm/qm_specificationline.md#codes) |
| [QM_SPECIFICATIONLINE](../../source/data-model/qm/qm_specificationline.md) | `qm_specification_id` | numeric(10,0) | yes | identifier | Quality Specification | Quality Specification | → [QM_SPECIFICATION](../../source/data-model/qm/qm_specification.md) |
| [QM_SPECIFICATIONLINE](../../source/data-model/qm/qm_specificationline.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [QM_SPECIFICATIONLINE](../../source/data-model/qm/qm_specificationline.md) | `qm_specificationline_uu` | character varying(36) | yes | text | QM_SpecificationLine_UU | QM_SpecificationLine_UU |  |
