---
title: "AD_PASSWORD_HISTORY"
order: 106
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.d00060
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_PASSWORD_HISTORY

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Password_History`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_password_history_id` | numeric(10,0) | PK | yes | Password History ID |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `password` | character varying(1024) |  |  |  |  |  |  |
| `salt` | character varying(16) |  |  | Salt |  |  |  |
| `datepasswordchanged` | timestamp without time zone |  |  | Date Password Changed |  |  |  |
| `ad_password_history_uu` | character varying(36) |  |  | AD_Password_History_UU |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_password_history.ad_password_history_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_password_history.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_password_history.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_password_history.ad_user_id → ad_user.ad_user_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_PASSWORD_HISTORY : ""
  AD_ORG ||--o{ AD_PASSWORD_HISTORY : ""
  AD_USER ||--o{ AD_PASSWORD_HISTORY : ""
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

39 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2025-10-30T11:24 | iD12 | `modify_column` | Salt | IDEMPIERE-6712 |
| 2025-10-30T11:24 | iD12 | `modify_column` | Salt | IDEMPIERE-6712 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | SALT | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_PASSWORD_HISTORY_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PASSWORD | IDEMPIERE-3862 |
| 2016-12-21T23:02 | i4.1 | `modify_column` | Updated | IDEMPIERE-2558 |
| 2016-12-21T23:02 | i4.1 | `modify_column` | Created | IDEMPIERE-2558 |
| 2016-12-21T23:02 | i4.1 | `modify_column` | IsActive | IDEMPIERE-2558 |
| 2016-12-21T23:02 | i4.1 | `modify_column` | UpdatedBy | IDEMPIERE-2558 |
| 2016-12-21T23:02 | i4.1 | `modify_column` | AD_Client_ID | IDEMPIERE-2558 |
| 2016-12-21T23:02 | i4.1 | `modify_column` | Created | IDEMPIERE-2558 |
| 2016-12-21T23:02 | i4.1 | `modify_column` | AD_Org_ID | IDEMPIERE-2558 |
| 2016-12-21T23:02 | i4.1 | `modify_column` | Updated | IDEMPIERE-2558 |
| 2016-12-21T23:02 | i4.1 | `add_constraint` |  | IDEMPIERE-2558 |
| 2016-12-21T23:02 | i4.1 | `modify_column` | AD_Org_ID | IDEMPIERE-2558 |

## Notes

<!-- ekos:manual id="table.ad_password_history.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
