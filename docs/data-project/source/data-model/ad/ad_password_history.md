---
title: "AD_PASSWORD_HISTORY"
order: 106
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.27ca02
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_PASSWORD_HISTORY

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Password_History`, access level 7 - System - Client - Org.

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_password_history_id` | Password History ID | numeric(10,0) | PK | yes | Password History ID; ⚠️ may hold personal data (credential); default `NULL::numeric` |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes | Tenant for this installation.; default `NULL::numeric` |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes | Organizational entity within tenant; default `NULL::numeric` |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  | User within the system - Internal or Business Partner Contact; default `NULL::numeric` |
| `password` |  | character varying(1024) |  |  | ⚠️ may hold personal data (credential); default `NULL::character varying` |
| `salt` | Salt | character varying(16) |  |  | Random data added to improve password hash effectiveness; default `NULL::character varying` |
| `datepasswordchanged` | Date Password Changed | timestamp without time zone |  |  | Date Password Changed; ⚠️ may hold personal data (credential) |
| `ad_password_history_uu` | AD_Password_History_UU | character varying(36) |  |  | AD_Password_History_UU; ⚠️ may hold personal data (credential); default `NULL::character varying` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records; default `NULL::numeric` |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records; default `NULL::numeric` |

values is given for 1 of 13 rows only: `isactive` (`Y` yes, `N` no).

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_password_history.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
