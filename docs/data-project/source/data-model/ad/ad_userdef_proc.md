---
title: "AD_USERDEF_PROC"
order: 218
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.152b05
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_USERDEF_PROC

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_UserDef_Proc`, access level 6 - System - Client.

## Columns

17 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_userdef_proc_id` | User defined Process | numeric(10,0) | PK | yes |  | Primary Key : User defined Process |
| `ad_userdef_proc_uu` | AD_UserDef_Proc_UU | character varying(36) |  |  |  | AD_UserDef_Proc_UU; default `NULL::character varying` |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `ad_role_id` | Role | numeric(10,0) | → [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  |  | Responsibility Role; default `NULL::numeric` |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact; default `NULL::numeric` |
| `name` | Name | character varying(60) |  |  |  | Alphanumeric identifier of the entity; default `NULL::character varying` |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record; default `NULL::character varying` |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint; default `NULL::character varying` |
| `ad_language` | Language | character varying(6) | → [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) |  |  | Language for this entity; default `NULL::character varying` |
| `isuserupdateable` | User updatable | character(1) |  |  | `Y` yes, `N` no | The field can be updated by the user; default `NULL::bpchar` |
| `ad_process_id` | Process | numeric(10,0) | → [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | yes |  | Process or Report |

## Check constraints

| name | expression |
|---|---|
| `ad_userdef_proc.ad_userdef_proc_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_userdef_proc.ad_userdef_proc_isuserupdateable_check` | `isuserupdateable = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) | ad_userdef_proc.ad_language → ad_language.ad_language | NO ACTION |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_userdef_proc.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | ad_userdef_proc.ad_role_id → ad_role.ad_role_id | CASCADE |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_userdef_proc.ad_user_id → ad_user.ad_user_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_USERDEF_PROC_PARAMETER](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | ad_userdef_proc_parameter.ad_userdef_proc_id → ad_userdef_proc.ad_userdef_proc_id | NO ACTION |
| [AD_USERDEF_PROC_PARAMETER](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | ad_userdef_proc_parameter.AD_UserDef_Proc_ID → ad_userdef_proc.ad_userdef_proc_id |  |

```mermaid
erDiagram
  AD_LANGUAGE ||--o{ AD_USERDEF_PROC : ""
  AD_PROCESS ||--o{ AD_USERDEF_PROC : ""
  AD_ROLE ||--o{ AD_USERDEF_PROC : ""
  AD_USER ||--o{ AD_USERDEF_PROC : ""
  AD_USERDEF_PROC ||--o{ AD_USERDEF_PROC_PARAMETER : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

51 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2021-06-02T10:00 | i8.2 | `create_index` |  | IDEMPIERE-4813 |
| 2021-06-02T10:00 | i8.2 | `create_index` |  | IDEMPIERE-4813 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HELP | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_LANGUAGE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_USERDEF_PROC_UU | IDEMPIERE-3862 |
| 2019-05-16T09:20 | i6.2z | `add_constraint` |  | IDEMPIERE-3971 |
| 2019-05-16T09:20 | i6.2z | `add_column` | Description | IDEMPIERE-3971 |
| 2019-05-16T09:20 | i6.2z | `add_constraint` |  | IDEMPIERE-3971 |
| 2019-05-16T09:20 | i6.2z | `add_column` | AD_User_ID | IDEMPIERE-3971 |
| 2019-05-16T09:20 | i6.2z | `add_column` | AD_Org_ID | IDEMPIERE-3971 |
| 2019-05-16T09:20 | i6.2z | `add_column` | CreatedBy | IDEMPIERE-3971 |
| 2019-05-16T09:20 | i6.2z | `add_column` | Name | IDEMPIERE-3971 |
| 2019-05-16T09:20 | i6.2z | `add_column` | Updated | IDEMPIERE-3971 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_userdef_proc.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
