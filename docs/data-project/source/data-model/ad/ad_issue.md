---
title: "AD_ISSUE"
order: 70
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.b8ee65
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_ISSUE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Issue`, access level 6 - System - Client.

## Columns

50 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_issue_id` | System Issue | numeric(10,0) | PK | yes |  | Automatically created or manually entered System Issue |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `releaseno` | Release No | character varying(10) |  | yes |  | Internal Release Number; default `'.'::character varying` |
| `version` | Version | character varying(40) |  | yes |  | Version of the table definition |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `username` | User Name | character varying(60) |  | yes |  | User Name |
| `supportemail` | Support EMail | character varying(60) |  |  |  | EMail address to send support information and updates to; ⚠️ may hold personal data (email) |
| `dbaddress` | DB Address | character varying(255) |  |  |  | JDBC URL of the database server; ⚠️ may hold personal data (postal address) |
| `local_host` | Local Host | character varying(120) |  |  |  | Local Host Info |
| `operatingsysteminfo` | Operating System | character varying(255) |  |  |  | Operating System Info |
| `releasetag` | Release Tag | character varying(60) |  |  |  | Release Tag |
| `databaseinfo` | Database | character varying(255) |  |  |  | Database Information |
| `javainfo` | Java Info | character varying(255) |  |  |  | Java Version Info |
| `remote_addr` | Remote Addr | character varying(60) |  |  |  | Remote Address |
| `remote_host` | Remote Host | character varying(120) |  |  |  | Remote host Info |
| `issuesummary` | Issue Summary | character varying(2000) |  | yes |  | Issue Summary |
| `comments` | Comments | character varying(2000) |  |  |  | Comments or additional information |
| `sourceclassname` | Source Class | character varying(255) |  |  |  | Source Class Name; ⚠️ may hold personal data (national id) |
| `sourcemethodname` | Source Method | character varying(60) |  |  |  | Source Method Name |
| `loggername` | Logger | character varying(255) |  |  |  | Logger Name |
| `lineno` | Line | numeric(10,0) |  |  |  | Line No; default `0` |
| `stacktrace` | Stack Trace | character varying(2000) |  |  |  | System Log Trace |
| `errortrace` | Error Trace | character varying(2000) |  |  |  | System Error Trace |
| `record_id` | Record ID | numeric(10,0) |  |  |  | Direct internal record ID |
| `requestdocumentno` | Request Document No | character varying(30) |  |  |  | iDempiere Request Document No |
| `a_asset_id` | Asset | numeric(10,0) | → [A_ASSET](../../../source/data-model/a/a_asset.md) |  |  | Asset used internally or by customers |
| `r_request_id` | Request | numeric(10,0) | → [R_REQUEST](../../../source/data-model/r/r_request.md) |  |  | Request from a Business Partner or Prospect |
| `responsetext` | Response Text | character varying(2000) |  |  |  | Request Response Text |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `isvanillasystem` | Vanilla System | character(1) |  |  | `N` No, `Y` Yes | The system was NOT compiled from Source - i.e. standard distribution; default `'N'::bpchar` |
| `isreproducible` | Reproducible | character(1) |  |  | `N` No, `Y` Yes | Problem can re reproduced in Gardenworld; default `'N'::bpchar` |
| `r_issueknown_id` | Known Issue | numeric(10,0) | → [R_ISSUEKNOWN](../../../source/data-model/r/r_issueknown.md) |  |  | Known Issue |
| `statisticsinfo` | Statistics | character varying(255) |  |  |  | Information to help profiling the system for solving support issues |
| `profileinfo` | Profile | character varying(4000) |  |  |  | Information to help profiling the system for solving support issues |
| `systemstatus` | System Status | character(1) |  | yes | `E` Evaluation, `I` Implementation, `P` Production | Status of the system - Support priority depends on system status |
| `r_issueproject_id` | Issue Project | numeric(10,0) | → [R_ISSUEPROJECT](../../../source/data-model/r/r_issueproject.md) |  |  | Implementation Projects |
| `r_issueuser_id` | Issue User | numeric(10,0) | → [R_ISSUEUSER](../../../source/data-model/r/r_issueuser.md) |  |  | User who reported issues |
| `r_issuesystem_id` | Issue System | numeric(10,0) | → [R_ISSUESYSTEM](../../../source/data-model/r/r_issuesystem.md) |  |  | System creating the issue |
| `issuesource` | Source | character(1) |  |  | `B` Workbench, `D` Detail, `F` WorkFlow, [6 more](#codes) | Issue Source |
| `ad_window_id` | Window | numeric(10,0) | → [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  | Data entry or display window |
| `ad_process_id` | Process | numeric(10,0) | → [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  | Process or Report |
| `ad_form_id` | Special Form | numeric(10,0) | → [AD_FORM](../../../source/data-model/ad/ad_form.md) |  |  | Special Form |
| `ad_issue_uu` | AD_Issue_UU | character varying(36) |  |  |  | AD_Issue_UU; default `NULL::character varying` |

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

## Codes

The values the application's code names for 4 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `ISREPRODUCIBLE` | `N` | No |
| `ISREPRODUCIBLE` | `Y` | Yes |
| `ISSUESOURCE` | `B` | Workbench |
| `ISSUESOURCE` | `D` | Detail |
| `ISSUESOURCE` | `F` | WorkFlow |
| `ISSUESOURCE` | `I` | Info |
| `ISSUESOURCE` | `P` | Process |
| `ISSUESOURCE` | `R` | Report |
| `ISSUESOURCE` | `T` | Task |
| `ISSUESOURCE` | `W` | Window |
| `ISSUESOURCE` | `X` | Form |
| `ISVANILLASYSTEM` | `N` | No |
| `ISVANILLASYSTEM` | `Y` | Yes |
| `SYSTEMSTATUS` | `E` | Evaluation |
| `SYSTEMSTATUS` | `I` | Implementation |
| `SYSTEMSTATUS` | `P` | Production |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_issue.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
