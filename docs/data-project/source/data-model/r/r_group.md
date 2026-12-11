---
title: "R_GROUP"
order: 4
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.191d87
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# R_GROUP

Area [R](../../../source/data-model/r/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_R_Group`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `r_group_id` | numeric(10,0) | PK | yes | Group |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `m_bom_id` | numeric(10,0) |  |  |  |  |  |  |
| `m_changenotice_id` | numeric(10,0) |  |  | Change Notice | [M_CHANGENOTICE](../../../source/data-model/m/m_changenotice.md) |  |  |
| `pp_product_bom_id` | numeric(10,0) |  |  | BOM &amp; Formula | [PP_PRODUCT_BOM](../../../source/data-model/pp/pp_product_bom.md) |  |  |
| `r_group_uu` | character varying(36) |  |  | R_Group_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `r_group.r_group_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [M_BOM](../../../source/data-model/m/m_bom.md) | r_group.m_bom_id → m_bom.m_bom_id | NO ACTION |
| [M_CHANGENOTICE](../../../source/data-model/m/m_changenotice.md) | r_group.m_changenotice_id → m_changenotice.m_changenotice_id | NO ACTION |
| [PP_PRODUCT_BOM](../../../source/data-model/pp/pp_product_bom.md) | r_group.pp_product_bom_id → pp_product_bom.pp_product_bom_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [R_GROUPUPDATES](../../../source/data-model/r/r_groupupdates.md) | r_groupupdates.r_group_id → r_group.r_group_id | NO ACTION |
| [R_REQUEST](../../../source/data-model/r/r_request.md) | r_request.r_group_id → r_group.r_group_id | NO ACTION |
| [R_REQUESTACTION](../../../source/data-model/r/r_requestaction.md) | r_requestaction.r_group_id → r_group.r_group_id | NO ACTION |

```mermaid
erDiagram
  M_BOM ||--o{ R_GROUP : ""
  M_CHANGENOTICE ||--o{ R_GROUP : ""
  PP_PRODUCT_BOM ||--o{ R_GROUP : ""
  R_GROUP ||--o{ R_GROUPUPDATES : ""
  R_GROUP ||--o{ R_REQUEST : ""
  R_GROUP ||--o{ R_REQUESTACTION : ""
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
| component | `org.adempiere.server` | read |  |  |

## Schema history

22 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.r_group.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
