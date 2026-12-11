---
title: "R_ISSUEKNOWN"
order: 7
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.07bf2c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# R_ISSUEKNOWN

Area [R](../../../source/data-model/r/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_R_IssueKnown`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `r_issueknown_id` | numeric(10,0) | PK | yes | Known Issue |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `issuesummary` | character varying(255) |  | yes | Issue Summary |  |  |  |
| `releaseno` | character varying(10) |  | yes | Release No |  |  |  |
| `sourceclassname` | character varying(60) |  |  | Source Class |  |  |  |
| `sourcemethodname` | character varying(60) |  |  | Source Method |  |  |  |
| `loggername` | character varying(60) |  |  | Logger |  |  |  |
| `lineno` | numeric(10,0) |  |  | Line |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `issuestatus` | character varying(2000) |  |  | Issue Status |  |  |  |
| `r_issuestatus_id` | numeric(10,0) |  |  | Issue Status | [R_ISSUESTATUS](../../../source/data-model/r/r_issuestatus.md) |  |  |
| `r_request_id` | numeric(10,0) |  |  | Request | [R_REQUEST](../../../source/data-model/r/r_request.md) |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `r_issuerecommendation_id` | numeric(10,0) |  |  | Issue Recommendation | [R_ISSUERECOMMENDATION](../../../source/data-model/r/r_issuerecommendation.md) |  |  |
| `r_issueknown_uu` | character varying(36) |  |  | R_IssueKnown_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.r_issueknown.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
