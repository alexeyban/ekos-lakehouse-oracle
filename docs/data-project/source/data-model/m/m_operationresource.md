---
title: "M_OPERATIONRESOURCE"
order: 59
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.932897
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_OPERATIONRESOURCE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_OperationResource`, access level 3 - Client - Org.

## Columns

18 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `m_operationresource_id` | Operation Resource | numeric(10,0) | PK | yes | Product Operation Resource |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `m_productoperation_id` | Product Operation | numeric(10,0) | → [M_PRODUCTOPERATION](../../../source/data-model/m/m_productoperation.md) | yes | Product Manufacturing Operation |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  | Comment or Hint |
| `a_asset_id` | Asset | numeric(10,0) | → [A_ASSET](../../../source/data-model/a/a_asset.md) |  | Asset used internally or by customers |
| `c_job_id` | Position | numeric(10,0) | → [C_JOB](../../../source/data-model/c/c_job.md) |  | Job Position |
| `setuptime` | Setup Time | numeric |  | yes | Setup time before starting Production; default `0` |
| `unitruntime` | Runtime per Unit | numeric |  | yes | Time to produce one unit; default `0` |
| `teardowntime` | Teardown Time | numeric |  | yes | Time at the end of the operation; default `0` |
| `m_operationresource_uu` | M_OperationResource_UU | character varying(36) |  |  | M_OperationResource_UU; default `NULL::character varying` |

values is given for 1 of 18 rows only: `isactive` (`Y` yes, `N` no).

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [A_ASSET](../../../source/data-model/a/a_asset.md) | m_operationresource.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [C_JOB](../../../source/data-model/c/c_job.md) | m_operationresource.c_job_id → c_job.c_job_id | NO ACTION |
| [M_PRODUCTOPERATION](../../../source/data-model/m/m_productoperation.md) | m_operationresource.m_productoperation_id → m_productoperation.m_productoperation_id | CASCADE |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  A_ASSET ||--o{ M_OPERATIONRESOURCE : ""
  C_JOB ||--o{ M_OPERATIONRESOURCE : ""
  M_PRODUCTOPERATION ||--o{ M_OPERATIONRESOURCE : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Schema history

22 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HELP | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_OPERATIONRESOURCE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_operationresource.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
