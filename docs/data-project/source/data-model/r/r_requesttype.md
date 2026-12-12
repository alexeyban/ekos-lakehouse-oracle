---
title: "R_REQUESTTYPE"
order: 21
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.540e2d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# R_REQUESTTYPE

Area [R](../../../source/data-model/r/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_R_RequestType`, access level 6 - System - Client.

## Columns

25 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `r_requesttype_id` | Request Type | numeric(10,0) | yes |  | Type of request (e.g. Inquiry, Complaint, ..) |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `isdefault` | Default | character(1) | yes | `Y` yes, `N` no | Default value; default `'N'::bpchar` |
| `isselfservice` | Self-Service | character(1) | yes | `Y` yes, `N` no | This is a Self-Service entry or this entry can be changed via Self-Service; default `'Y'::bpchar` |
| `duedatetolerance` | Due Date Tolerance | numeric(10,0) | yes |  | Tolerance in days between the Date Next Action and the date the request is regarded as overdue; default `7` |
| `isemailwhenoverdue` | EMail when Overdue | character(1) | yes | `Y` yes, `N` no | Send EMail when Request becomes overdue; named like personal data (email) but a yes/no flag; default `'N'::bpchar` |
| `isemailwhendue` | EMail when Due | character(1) | yes | `Y` yes, `N` no | Send EMail when Request becomes due; named like personal data (email) but a yes/no flag; default `'N'::bpchar` |
| `isinvoiced` | Invoiced | character(1) |  | `Y` yes, `N` no | Is this invoiced? |
| `autoduedatedays` | Auto Due Date Days | numeric(10,0) |  |  | Automatic Due Date Days |
| `confidentialtype` | Confidentiality | character(1) | yes | `A` Public Information, `C` Partner Confidential, `I` Internal, [1 more](#codes) | Type of Confidentiality; default `'C'::bpchar` |
| `isautochangerequest` | Create Change Request | character(1) | yes | `Y` yes, `N` no | Automatically create BOM (Engineering) Change Request; default `'N'::bpchar` |
| `isconfidentialinfo` | Confidential Info | character(1) | yes | `Y` yes, `N` no | Can enter confidential information; default `'N'::bpchar` |
| `r_statuscategory_id` | Status Category | numeric(10,0) | yes |  | Request Status Category |
| `isindexed` | Indexed | character(1) | yes | `Y` yes, `N` no | Index the document for the internal search engine; default `'Y'::bpchar` |
| `r_requesttype_uu` | R_RequestType_UU | character varying(36) |  |  | R_RequestType_UU; default `NULL::character varying` |
| `headercolor` | Header Color | character varying(7) |  |  | Header color of calendar dashlet; default `NULL::character varying` |
| `contentcolor` | Content Color | character varying(7) |  |  | Content color of calendar dashlet; default `NULL::character varying` |

key is given for 2 of 25 rows only: `r_requesttype_id` (PK); `r_statuscategory_id` (→ [R_STATUSCATEGORY](../../../source/data-model/r/r_statuscategory.md)).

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

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `CONFIDENTIALTYPE` | `A` | Public Information |
| `CONFIDENTIALTYPE` | `C` | Partner Confidential |
| `CONFIDENTIALTYPE` | `I` | Internal |
| `CONFIDENTIALTYPE` | `P` | Private Information |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read |
| component | `org.adempiere.server` | read |
| component | `org.adempiere.ui.zk` | read |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.r_requesttype.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
