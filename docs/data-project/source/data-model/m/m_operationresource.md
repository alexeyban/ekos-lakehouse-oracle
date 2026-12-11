---
title: "M_OPERATIONRESOURCE"
order: 59
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.58588a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_OPERATIONRESOURCE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_OperationResource`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_operationresource_id` | numeric(10,0) | PK | yes | Operation Resource |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `m_productoperation_id` | numeric(10,0) |  | yes | Product Operation | [M_PRODUCTOPERATION](../../../source/data-model/m/m_productoperation.md) |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `a_asset_id` | numeric(10,0) |  |  | Asset | [A_ASSET](../../../source/data-model/a/a_asset.md) |  |  |
| `c_job_id` | numeric(10,0) |  |  | Position | [C_JOB](../../../source/data-model/c/c_job.md) |  |  |
| `setuptime` | numeric |  | yes | Setup Time |  |  |  |
| `unitruntime` | numeric |  | yes | Runtime per Unit |  |  |  |
| `teardowntime` | numeric |  | yes | Teardown Time |  |  |  |
| `m_operationresource_uu` | character varying(36) |  |  | M_OperationResource_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.m_operationresource.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
