---
title: "R_ISSUEKNOWN"
order: 7
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.0c5a9c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# R_ISSUEKNOWN

Area [R](../../../source/data-model/r/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_R_IssueKnown`, access level 6 - System - Client.

## Columns

21 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `r_issueknown_id` | Known Issue | numeric(10,0) | PK | yes | Known Issue |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `issuesummary` | Issue Summary | character varying(255) |  | yes | Issue Summary |
| `releaseno` | Release No | character varying(10) |  | yes | Internal Release Number |
| `sourceclassname` | Source Class | character varying(60) |  |  | Source Class Name; ⚠️ may hold personal data (national id) |
| `sourcemethodname` | Source Method | character varying(60) |  |  | Source Method Name |
| `loggername` | Logger | character varying(60) |  |  | Logger Name |
| `lineno` | Line | numeric(10,0) |  |  | Line No; default `0` |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `issuestatus` | Issue Status | character varying(2000) |  |  | Current Status of the Issue |
| `r_issuestatus_id` | Issue Status | numeric(10,0) | → [R_ISSUESTATUS](../../../source/data-model/r/r_issuestatus.md) |  | Status of an Issue |
| `r_request_id` | Request | numeric(10,0) | → [R_REQUEST](../../../source/data-model/r/r_request.md) |  | Request from a Business Partner or Prospect |
| `processing` | Process Now | character(1) |  |  | Process Now |
| `r_issuerecommendation_id` | Issue Recommendation | numeric(10,0) | → [R_ISSUERECOMMENDATION](../../../source/data-model/r/r_issuerecommendation.md) |  | Recommendations how to fix an Issue |
| `r_issueknown_uu` | R_IssueKnown_UU | character varying(36) |  |  | R_IssueKnown_UU; default `NULL::character varying` |

values is given for 2 of 21 rows only: `isactive` (`Y` yes, `N` no); `processing` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `r_issueknown.r_issueknown_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [R_ISSUERECOMMENDATION](../../../source/data-model/r/r_issuerecommendation.md) | r_issueknown.r_issuerecommendation_id → r_issuerecommendation.r_issuerecommendation_id | NO ACTION |
| [R_ISSUESTATUS](../../../source/data-model/r/r_issuestatus.md) | r_issueknown.r_issuestatus_id → r_issuestatus.r_issuestatus_id | NO ACTION |
| [R_REQUEST](../../../source/data-model/r/r_request.md) | r_issueknown.r_request_id → r_request.r_request_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_ISSUE](../../../source/data-model/ad/ad_issue.md) | ad_issue.r_issueknown_id → r_issueknown.r_issueknown_id | NO ACTION |

```mermaid
erDiagram
  R_ISSUEKNOWN ||--o{ AD_ISSUE : ""
  R_ISSUERECOMMENDATION ||--o{ R_ISSUEKNOWN : ""
  R_ISSUESTATUS ||--o{ R_ISSUEKNOWN : ""
  R_REQUEST ||--o{ R_ISSUEKNOWN : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

37 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `create_index` |  | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_8_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ISSUESUMMARY | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | SOURCEMETHODNAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | SOURCECLASSNAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_5_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.r_issueknown.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
