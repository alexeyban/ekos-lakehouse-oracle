---
title: "QM_SPECIFICATIONLINE"
order: 2
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.addad0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# QM_SPECIFICATIONLINE

Area [QM](../../../source/data-model/qm/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_QM_SpecificationLine`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `qm_specificationline_id` | numeric(10,0) | PK | yes | QM Specification Line |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `seqno` | numeric(10,0) |  |  | Sequence |  |  |  |
| `m_attribute_id` | numeric(10,0) |  | yes | Attribute | [M_ATTRIBUTE](../../../source/data-model/m/m_attribute.md) |  |  |
| `validfrom` | character varying(22) |  |  | Valid from |  |  |  |
| `validto` | timestamp without time zone |  |  | Valid to |  |  |  |
| `andor` | character(1) |  | yes | And/Or |  |  |  |
| `value` | character varying(40) |  |  | Search Key |  |  |  |
| `operation` | character(2) |  | yes | Operation |  |  |  |
| `qm_specification_id` | numeric(10,0) |  |  | Quality Specification | [QM_SPECIFICATION](../../../source/data-model/qm/qm_specification.md) |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `qm_specificationline_uu` | character varying(36) |  |  | QM_SpecificationLine_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `qm_specificationline.qm_specificationline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [M_ATTRIBUTE](../../../source/data-model/m/m_attribute.md) | qm_specificationline.m_attribute_id → m_attribute.m_attribute_id | NO ACTION |
| [QM_SPECIFICATION](../../../source/data-model/qm/qm_specification.md) | qm_specificationline.qm_specification_id → qm_specification.qm_specification_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  M_ATTRIBUTE ||--o{ QM_SPECIFICATIONLINE : ""
  QM_SPECIFICATION ||--o{ QM_SPECIFICATIONLINE : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

23 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | QM_SPECIFICATIONLINE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALIDFROM | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.qm_specificationline.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
