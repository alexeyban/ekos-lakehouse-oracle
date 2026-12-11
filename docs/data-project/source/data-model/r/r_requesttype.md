---
title: "R_REQUESTTYPE"
order: 21
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.4b55da
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# R_REQUESTTYPE

Area [R](../../../source/data-model/r/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_R_RequestType`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `r_requesttype_id` | numeric(10,0) | PK | yes | Request Type |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `isdefault` | character(1) |  | yes | Default |  |  |  |
| `isselfservice` | character(1) |  | yes | Self-Service |  |  |  |
| `duedatetolerance` | numeric(10,0) |  | yes | Due Date Tolerance |  |  |  |
| `isemailwhenoverdue` | character(1) |  | yes | EMail when Overdue |  |  |  |
| `isemailwhendue` | character(1) |  | yes | EMail when Due |  |  |  |
| `isinvoiced` | character(1) |  |  | Invoiced |  |  |  |
| `autoduedatedays` | numeric(10,0) |  |  | Auto Due Date Days |  |  |  |
| `confidentialtype` | character(1) |  | yes | Confidentiality |  |  |  |
| `isautochangerequest` | character(1) |  | yes | Create Change Request |  |  |  |
| `isconfidentialinfo` | character(1) |  | yes | Confidential Info |  |  |  |
| `r_statuscategory_id` | numeric(10,0) |  | yes | Status Category | [R_STATUSCATEGORY](../../../source/data-model/r/r_statuscategory.md) |  |  |
| `isindexed` | character(1) |  | yes | Indexed |  |  |  |
| `r_requesttype_uu` | character varying(36) |  |  | R_RequestType_UU |  |  |  |
| `headercolor` | character varying(7) |  |  | Header Color |  |  |  |
| `contentcolor` | character varying(7) |  |  | Content Color |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `r_requesttype.r_requesttype_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [R_STATUSCATEGORY](../../../source/data-model/r/r_statuscategory.md) | r_requesttype.r_statuscategory_id → r_statuscategory.r_statuscategory_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_USERBPACCESS](../../../source/data-model/ad/ad_userbpaccess.md) | ad_userbpaccess.r_requesttype_id → r_requesttype.r_requesttype_id | CASCADE |
| [K_INDEX](../../../source/data-model/k/k_index.md) | k_index.r_requesttype_id → r_requesttype.r_requesttype_id | CASCADE |
| [K_INDEXSTOP](../../../source/data-model/k/k_indexstop.md) | k_indexstop.r_requesttype_id → r_requesttype.r_requesttype_id | CASCADE |
| [PA_MEASURE](../../../source/data-model/pa/pa_measure.md) | pa_measure.r_requesttype_id → r_requesttype.r_requesttype_id | NO ACTION |
| [R_REQUEST](../../../source/data-model/r/r_request.md) | r_request.r_requesttype_id → r_requesttype.r_requesttype_id | NO ACTION |
| [R_REQUESTACTION](../../../source/data-model/r/r_requestaction.md) | r_requestaction.r_requesttype_id → r_requesttype.r_requesttype_id | NO ACTION |
| [R_REQUESTPROCESSOR](../../../source/data-model/r/r_requestprocessor.md) | r_requestprocessor.r_requesttype_id → r_requesttype.r_requesttype_id | NO ACTION |
| [R_REQUESTPROCESSOR_ROUTE](../../../source/data-model/r/r_requestprocessor_route.md) | r_requestprocessor_route.r_requesttype_id → r_requesttype.r_requesttype_id | NO ACTION |
| [R_REQUESTTYPEUPDATES](../../../source/data-model/r/r_requesttypeupdates.md) | r_requesttypeupdates.r_requesttype_id → r_requesttype.r_requesttype_id | NO ACTION |

```mermaid
erDiagram
  R_REQUESTTYPE ||--o{ AD_USERBPACCESS : ""
  R_REQUESTTYPE ||--o{ K_INDEX : ""
  R_REQUESTTYPE ||--o{ K_INDEXSTOP : ""
  R_REQUESTTYPE ||--o{ PA_MEASURE : ""
  R_REQUESTTYPE ||--o{ R_REQUEST : ""
  R_REQUESTTYPE ||--o{ R_REQUESTACTION : ""
  R_REQUESTTYPE ||--o{ R_REQUESTPROCESSOR : ""
  R_REQUESTTYPE ||--o{ R_REQUESTPROCESSOR_ROUTE : ""
  R_REQUESTTYPE ||--o{ R_REQUESTTYPEUPDATES : ""
  R_STATUSCATEGORY ||--o{ R_REQUESTTYPE : ""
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
| component | `org.adempiere.server` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |

## Schema history

21 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HEADERCOLOR | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | R_REQUESTTYPE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CONTENTCOLOR | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.r_requesttype.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
