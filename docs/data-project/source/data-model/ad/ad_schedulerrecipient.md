---
title: "AD_SCHEDULERRECIPIENT"
order: 162
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.56abd1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_SCHEDULERRECIPIENT

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_SchedulerRecipient`, access level 6 - System - Client.

## Columns

15 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_schedulerrecipient_id` | Scheduler Recipient | numeric(10,0) | PK | yes |  | Recipient of the Scheduler Notification |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `ad_scheduler_id` | Scheduler | numeric(10,0) | → [AD_SCHEDULER](../../../source/data-model/ad/ad_scheduler.md) | yes |  | Schedule Processes |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact |
| `ad_role_id` | Role | numeric(10,0) | → [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  |  | Responsibility Role |
| `ad_schedulerrecipient_uu` | AD_SchedulerRecipient_UU | character varying(36) |  |  |  | AD_SchedulerRecipient_UU; default `NULL::character varying` |
| `isupload` | Upload | character(1) |  | yes | `Y` yes, `N` no | Upload; default `'N'::bpchar` |
| `ad_authorizationaccount_id` | Authorization Account | numeric(10,0) | → [AD_AUTHORIZATIONACCOUNT](../../../source/data-model/ad/ad_authorizationaccount.md) |  |  | Authorization Account; default `NULL::numeric` |
| `filename` | File Name | character varying(255) |  |  |  | Name of the local file or URL; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_schedulerrecipient.ad_schedulerrecipient_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_schedulerrecipient.ad_schedulerrecipient_isupload_check` | `isupload = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_AUTHORIZATIONACCOUNT](../../../source/data-model/ad/ad_authorizationaccount.md) | ad_schedulerrecipient.ad_authorizationaccount_id → ad_authorizationaccount.ad_authorizationaccount_id | NO ACTION |
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | ad_schedulerrecipient.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [AD_SCHEDULER](../../../source/data-model/ad/ad_scheduler.md) | ad_schedulerrecipient.ad_scheduler_id → ad_scheduler.ad_scheduler_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_schedulerrecipient.ad_user_id → ad_user.ad_user_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_AUTHORIZATIONACCOUNT ||--o{ AD_SCHEDULERRECIPIENT : ""
  AD_ROLE ||--o{ AD_SCHEDULERRECIPIENT : ""
  AD_SCHEDULER ||--o{ AD_SCHEDULERRECIPIENT : ""
  AD_USER ||--o{ AD_SCHEDULERRECIPIENT : ""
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

## Schema history

19 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-05-09T10:48 | i8.2z | `add_column` | IsUpload | IDEMPIERE-4771 |
| 2021-05-09T10:48 | i8.2z | `add_constraint` |  | IDEMPIERE-4771 |
| 2021-05-09T10:48 | i8.2z | `add_column` | FileName | IDEMPIERE-4771 |
| 2021-05-09T10:48 | i8.2z | `add_constraint` |  | IDEMPIERE-4771 |
| 2021-05-09T10:48 | i8.2z | `add_column` | IsUpload | IDEMPIERE-4771 |
| 2021-05-09T10:48 | i8.2z | `add_column` | AD_AuthorizationAccount_ID | IDEMPIERE-4771 |
| 2021-05-09T10:48 | i8.2z | `add_column` | FileName | IDEMPIERE-4771 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_schedulerrecipient.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
