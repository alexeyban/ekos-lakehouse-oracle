---
title: "AD_ISSUE"
order: 70
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.fdc41d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_ISSUE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Issue`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_issue_id` | numeric(10,0) | PK | yes | System Issue |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `releaseno` | character varying(10) |  | yes | Release No |  |  |  |
| `version` | character varying(40) |  | yes | Version |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `username` | character varying(60) |  | yes | User Name |  |  |  |
| `supportemail` | character varying(60) |  |  | Support EMail |  |  |  |
| `dbaddress` | character varying(255) |  |  | DB Address |  |  |  |
| `local_host` | character varying(120) |  |  | Local Host |  |  |  |
| `operatingsysteminfo` | character varying(255) |  |  | Operating System |  |  |  |
| `releasetag` | character varying(60) |  |  | Release Tag |  |  |  |
| `databaseinfo` | character varying(255) |  |  | Database |  |  |  |
| `javainfo` | character varying(255) |  |  | Java Info |  |  |  |
| `remote_addr` | character varying(60) |  |  | Remote Addr |  |  |  |
| `remote_host` | character varying(120) |  |  | Remote Host |  |  |  |
| `issuesummary` | character varying(2000) |  | yes | Issue Summary |  |  |  |
| `comments` | character varying(2000) |  |  | Comments |  |  |  |
| `sourceclassname` | character varying(255) |  |  | Source Class |  |  |  |
| `sourcemethodname` | character varying(60) |  |  | Source Method |  |  |  |
| `loggername` | character varying(255) |  |  | Logger |  |  |  |
| `lineno` | numeric(10,0) |  |  | Line |  |  |  |
| `stacktrace` | character varying(2000) |  |  | Stack Trace |  |  |  |
| `errortrace` | character varying(2000) |  |  | Error Trace |  |  |  |
| `record_id` | numeric(10,0) |  |  | Record ID |  |  |  |
| `requestdocumentno` | character varying(30) |  |  | Request Document No |  |  |  |
| `a_asset_id` | numeric(10,0) |  |  | Asset | [A_ASSET](../../../source/data-model/a/a_asset.md) |  |  |
| `r_request_id` | numeric(10,0) |  |  | Request | [R_REQUEST](../../../source/data-model/r/r_request.md) |  |  |
| `responsetext` | character varying(2000) |  |  | Response Text |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `isvanillasystem` | character(1) |  |  | Vanilla System |  |  |  |
| `isreproducible` | character(1) |  |  | Reproducible |  |  |  |
| `r_issueknown_id` | numeric(10,0) |  |  | Known Issue | [R_ISSUEKNOWN](../../../source/data-model/r/r_issueknown.md) |  |  |
| `statisticsinfo` | character varying(255) |  |  | Statistics |  |  |  |
| `profileinfo` | character varying(4000) |  |  | Profile |  |  |  |
| `systemstatus` | character(1) |  | yes | System Status |  |  |  |
| `r_issueproject_id` | numeric(10,0) |  |  | Issue Project | [R_ISSUEPROJECT](../../../source/data-model/r/r_issueproject.md) |  |  |
| `r_issueuser_id` | numeric(10,0) |  |  | Issue User | [R_ISSUEUSER](../../../source/data-model/r/r_issueuser.md) |  |  |
| `r_issuesystem_id` | numeric(10,0) |  |  | Issue System | [R_ISSUESYSTEM](../../../source/data-model/r/r_issuesystem.md) |  |  |
| `issuesource` | character(1) |  |  | Source |  |  |  |
| `ad_window_id` | numeric(10,0) |  |  | Window | [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  |
| `ad_process_id` | numeric(10,0) |  |  | Process | [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  |
| `ad_form_id` | numeric(10,0) |  |  | Special Form | [AD_FORM](../../../source/data-model/ad/ad_form.md) |  |  |
| `ad_issue_uu` | character varying(36) |  |  | AD_Issue_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_issue.ad_issue_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_issue.ad_issue_isreproducible_check` | `isreproducible = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_issue.ad_issue_isvanillasystem_check` | `isvanillasystem = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_issue.ad_issue_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_FORM](../../../source/data-model/ad/ad_form.md) | ad_issue.ad_form_id → ad_form.ad_form_id | SET NULL |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_issue.ad_process_id → ad_process.ad_process_id | SET NULL |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | ad_issue.ad_window_id → ad_window.ad_window_id | SET NULL |
| [A_ASSET](../../../source/data-model/a/a_asset.md) | ad_issue.a_asset_id → a_asset.a_asset_id | SET NULL |
| [R_ISSUEKNOWN](../../../source/data-model/r/r_issueknown.md) | ad_issue.r_issueknown_id → r_issueknown.r_issueknown_id | NO ACTION |
| [R_ISSUEPROJECT](../../../source/data-model/r/r_issueproject.md) | ad_issue.r_issueproject_id → r_issueproject.r_issueproject_id | NO ACTION |
| [R_ISSUESYSTEM](../../../source/data-model/r/r_issuesystem.md) | ad_issue.r_issuesystem_id → r_issuesystem.r_issuesystem_id | NO ACTION |
| [R_ISSUEUSER](../../../source/data-model/r/r_issueuser.md) | ad_issue.r_issueuser_id → r_issueuser.r_issueuser_id | NO ACTION |
| [R_REQUEST](../../../source/data-model/r/r_request.md) | ad_issue.r_request_id → r_request.r_request_id | SET NULL |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_FORM ||--o{ AD_ISSUE : ""
  AD_PROCESS ||--o{ AD_ISSUE : ""
  AD_WINDOW ||--o{ AD_ISSUE : ""
  A_ASSET ||--o{ AD_ISSUE : ""
  R_ISSUEKNOWN ||--o{ AD_ISSUE : ""
  R_ISSUEPROJECT ||--o{ AD_ISSUE : ""
  R_ISSUESYSTEM ||--o{ AD_ISSUE : ""
  R_ISSUEUSER ||--o{ AD_ISSUE : ""
  R_REQUEST ||--o{ AD_ISSUE : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

111 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-09-01T09:24 | i9 | `modify_column` | ProfileInfo | IDEMPIERE-5342 |
| 2022-09-01T09:24 | i9 | `modify_column` | ProfileInfo | IDEMPIERE-5342 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.ad_issue.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
