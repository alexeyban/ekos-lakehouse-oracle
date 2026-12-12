---
title: "PA_DOCUMENTSTATUS"
order: 9
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.a38edd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# PA_DOCUMENTSTATUS

Area [PA](../../../source/data-model/pa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_PA_DocumentStatus`, access level 7 - System - Client - Org.

## Columns

24 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `pa_documentstatus_id` | Document Status | numeric(10,0) | PK | yes | Document Status |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `ad_role_id` | Role | numeric(10,0) | → [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  | Responsibility Role |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  | User within the system - Internal or Business Partner Contact |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  | Financial Project |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `seqno` | Sequence | numeric(10,0) |  | yes | Method of ordering records; lowest number comes first |
| `name_printcolor_id` | Print Color for Name | numeric(10,0) | → [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) |  | Print Color for Name |
| `name_printfont_id` | Print Font for Name | numeric(10,0) | → [AD_PRINTFONT](../../../source/data-model/ad/ad_printfont.md) |  | Print Font for Name |
| `number_printcolor_id` | Print Color for Number | numeric(10,0) | → [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) (code) |  | Print Color for Number |
| `number_printfont_id` | Print Font for Number | numeric(10,0) | → [AD_PRINTFONT](../../../source/data-model/ad/ad_printfont.md) (code) |  | Print Font for Number |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) | yes | Database Table information |
| `whereclause` | Sql WHERE | character varying(2000) |  |  | Fully qualified SQL WHERE clause |
| `ad_window_id` | Window | numeric(10,0) | → [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  | Data entry or display window |
| `ad_form_id` | Special Form | numeric(10,0) | → [AD_FORM](../../../source/data-model/ad/ad_form.md) |  | Special Form |
| `pa_documentstatus_uu` | PA_DocumentStatus_UU | character varying(36) |  |  | PA_DocumentStatus_UU; default `NULL::character varying` |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes | Dictionary Entity Type; Determines ownership and synchronization; default `'U'::character varying` |

values is given for 1 of 24 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `pa_documentstatus.pa_docstatus_active_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | pa_documentstatus.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_FORM](../../../source/data-model/ad/ad_form.md) | pa_documentstatus.ad_form_id → ad_form.ad_form_id | NO ACTION |
| [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) | pa_documentstatus.name_printcolor_id → ad_printcolor.ad_printcolor_id | NO ACTION |
| [AD_PRINTFONT](../../../source/data-model/ad/ad_printfont.md) | pa_documentstatus.name_printfont_id → ad_printfont.ad_printfont_id | NO ACTION |
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | pa_documentstatus.ad_role_id → ad_role.ad_role_id | CASCADE |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | pa_documentstatus.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | pa_documentstatus.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | pa_documentstatus.ad_window_id → ad_window.ad_window_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | pa_documentstatus.c_project_id → c_project.c_project_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [PA_DOCUMENTSTATUSACCESS](../../../source/data-model/pa/pa_documentstatusaccess.md) | pa_documentstatusaccess.pa_documentstatus_id → pa_documentstatus.pa_documentstatus_id | NO ACTION |
| [PA_DOCUMENTSTATUS_TRL](../../../source/data-model/pa/pa_documentstatus_trl.md) | pa_documentstatus_trl.PA_DocumentStatus_ID → pa_documentstatus.pa_documentstatus_id |  |
| [PA_DOCUMENTSTATUS_TRL](../../../source/data-model/pa/pa_documentstatus_trl.md) | pa_documentstatus_trl.pa_documentstatus_id → pa_documentstatus.pa_documentstatus_id | NO ACTION |

```mermaid
erDiagram
  AD_ENTITYTYPE ||--o{ PA_DOCUMENTSTATUS : ""
  AD_FORM ||--o{ PA_DOCUMENTSTATUS : ""
  AD_PRINTCOLOR ||--o{ PA_DOCUMENTSTATUS : ""
  AD_PRINTFONT ||--o{ PA_DOCUMENTSTATUS : ""
  AD_ROLE ||--o{ PA_DOCUMENTSTATUS : ""
  AD_TABLE ||--o{ PA_DOCUMENTSTATUS : ""
  AD_USER ||--o{ PA_DOCUMENTSTATUS : ""
  AD_WINDOW ||--o{ PA_DOCUMENTSTATUS : ""
  C_PROJECT ||--o{ PA_DOCUMENTSTATUS : ""
  PA_DOCUMENTSTATUS ||--o{ PA_DOCUMENTSTATUSACCESS : ""
  PA_DOCUMENTSTATUS ||--o{ PA_DOCUMENTSTATUS_TRL : ""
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

95 change(s); the latest:

release: iD12 (all 15 rows).

tickets: IDEMPIERE-6435 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2025-02-22T15:13 | `add_column` | Name_PrintColorZero_ID |
| 2025-02-22T15:13 | `add_column` | Name_PrintColorZero_ID |
| 2025-02-22T15:13 | `add_column` | AD_InfoWindow_ID |
| 2025-02-22T15:13 | `add_constraint` |  |
| 2025-02-22T15:13 | `add_constraint` |  |
| 2025-02-22T15:13 | `add_constraint` |  |
| 2025-02-22T15:13 | `add_constraint` |  |
| 2025-02-22T15:13 | `add_column` | Help |
| 2025-02-22T15:13 | `add_column` | Help |
| 2025-02-22T15:13 | `add_column` | AD_FieldGroup_ID |
| 2025-02-22T15:13 | `add_column` | AD_FieldGroup_ID |
| 2025-02-22T15:13 | `add_constraint` |  |
| 2025-02-22T15:13 | `add_constraint` |  |
| 2025-02-22T15:13 | `add_constraint` |  |
| 2025-02-22T15:13 | `add_column` | AD_InfoWindow_ID |

## Open conflicts

explanation: unexplained (all 6 rows).

| type | attribute |
|---|---|
| `model_column_missing` | `columns.AD_FieldGroup_ID` |
| `model_column_missing` | `columns.AD_InfoWindow_ID` |
| `model_column_missing` | `columns.AD_Process_ID` |
| `model_column_missing` | `columns.Help` |
| `model_column_missing` | `columns.IsHideWhenZero` |
| `model_column_missing` | `columns.Name_PrintColorZero_ID` |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.pa_documentstatus.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
