---
title: "AD_SCHEDULERRECIPIENT"
order: 162
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.8d89a4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_SCHEDULERRECIPIENT

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_SchedulerRecipient`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_schedulerrecipient_id` | numeric(10,0) | PK | yes | Scheduler Recipient |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_scheduler_id` | numeric(10,0) |  | yes | Scheduler | [AD_SCHEDULER](../../../source/data-model/ad/ad_scheduler.md) |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `ad_role_id` | numeric(10,0) |  |  | Role | [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  |  |
| `ad_schedulerrecipient_uu` | character varying(36) |  |  | AD_SchedulerRecipient_UU |  |  |  |
| `isupload` | character(1) |  | yes | Upload |  |  |  |
| `ad_authorizationaccount_id` | numeric(10,0) |  |  | Authorization Account | [AD_AUTHORIZATIONACCOUNT](../../../source/data-model/ad/ad_authorizationaccount.md) |  |  |
| `filename` | character varying(255) |  |  | File Name |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.ad_schedulerrecipient.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
