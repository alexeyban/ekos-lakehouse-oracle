---
title: "R_REQUESTUPDATE"
order: 23
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.20d9af
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# R_REQUESTUPDATE

Area [R](../../../source/data-model/r/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_R_RequestUpdate`, access level 7 - System - Client - Org.

## Columns

17 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `r_requestupdate_id` | Request Update | numeric(10,0) | PK | yes |  | Request Updates |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `r_request_id` | Request | numeric(10,0) | → [R_REQUEST](../../../source/data-model/r/r_request.md) | yes |  | Request from a Business Partner or Prospect |
| `confidentialtypeentry` | Entry Confidentiality | character(1) |  | yes | `A` Public Information, `C` Partner Confidential, `I` Internal, [1 more](#codes) | Confidentiality of the individual entry |
| `starttime` | Start Time | timestamp without time zone |  |  |  | Time started |
| `endtime` | End Time | timestamp without time zone |  |  |  | End of the time span |
| `qtyspent` | Quantity Used | numeric |  |  |  | Quantity used for this event; default `0` |
| `qtyinvoiced` | Quantity Invoiced | numeric |  |  |  | Invoiced Quantity; default `0` |
| `m_productspent_id` | Product Used | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  | Product/Resource/Service used in Request |
| `result` | Result | character varying(2000) |  |  |  | Result of the action taken |
| `r_requestupdate_uu` | R_RequestUpdate_UU | character varying(36) |  |  |  | R_RequestUpdate_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `r_requestupdate.r_requestupdate_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | r_requestupdate.m_productspent_id → m_product.m_product_id | NO ACTION |
| [R_REQUEST](../../../source/data-model/r/r_request.md) | r_requestupdate.r_request_id → r_request.r_request_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  M_PRODUCT ||--o{ R_REQUESTUPDATE : ""
  R_REQUEST ||--o{ R_REQUESTUPDATE : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `CONFIDENTIALTYPEENTRY` | `A` | Public Information |
| `CONFIDENTIALTYPEENTRY` | `C` | Partner Confidential |
| `CONFIDENTIALTYPEENTRY` | `I` | Internal |
| `CONFIDENTIALTYPEENTRY` | `P` | Private Information |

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

## Schema history

12 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | RESULT | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | R_REQUESTUPDATE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.r_requestupdate.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
