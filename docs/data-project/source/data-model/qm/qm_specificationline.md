---
title: "QM_SPECIFICATIONLINE"
order: 2
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.f83119
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# QM_SPECIFICATIONLINE

Area [QM](../../../source/data-model/qm/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_QM_SpecificationLine`, access level 3 - Client - Org.

## Columns

17 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `qm_specificationline_id` | QM Specification Line | numeric(10,0) | PK | yes |  | QM Specification Line |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `seqno` | Sequence | numeric(10,0) |  |  |  | Method of ordering records; lowest number comes first |
| `m_attribute_id` | Attribute | numeric(10,0) | → [M_ATTRIBUTE](../../../source/data-model/m/m_attribute.md) | yes |  | Product Attribute |
| `validfrom` | Valid from | character varying(22) |  |  |  | Valid from including this date (first day) |
| `validto` | Valid to | timestamp without time zone |  |  |  | Valid to including this date (last day) |
| `andor` | And/Or | character(1) |  | yes | `A` And, `O` Or | Logical operation: AND or OR |
| `value` | Search Key | character varying(40) |  |  |  | Search key for the record in the format required - must be unique |
| `operation` | Operation | character(2) |  | yes | `!=` !=, `<<` &lt;, `<=` &lt;=, [6 more](#codes) | Compare Operation |
| `qm_specification_id` | Quality Specification | numeric(10,0) | → [QM_SPECIFICATION](../../../source/data-model/qm/qm_specification.md) |  |  | Quality Specification |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `qm_specificationline_uu` | QM_SpecificationLine_UU | character varying(36) |  |  |  | QM_SpecificationLine_UU; default `NULL::character varying` |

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

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `ANDOR` | `A` | And |
| `ANDOR` | `O` | Or |
| `OPERATION` | `!=` | != |
| `OPERATION` | `<<` | &lt; |
| `OPERATION` | `<=` | &lt;= |
| `OPERATION` | `==` | = |
| `OPERATION` | `>=` | &gt;= |
| `OPERATION` | `>>` | &gt; |
| `OPERATION` | `AB` | \|&lt;x&gt;\| |
| `OPERATION` | `SQ` | sql |
| `OPERATION` | `~~` | ~ |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.qm_specificationline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
