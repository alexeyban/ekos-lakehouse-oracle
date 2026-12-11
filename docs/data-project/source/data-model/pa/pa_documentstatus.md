---
title: "PA_DOCUMENTSTATUS"
order: 9
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.1e17fd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# PA_DOCUMENTSTATUS

Area [PA](../../../source/data-model/pa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_PA_DocumentStatus`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `pa_documentstatus_id` | numeric(10,0) | PK | yes | Document Status |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_role_id` | numeric(10,0) |  |  | Role | [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `c_project_id` | numeric(10,0) |  |  | Project | [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `seqno` | numeric(10,0) |  | yes | Sequence |  |  |  |
| `name_printcolor_id` | numeric(10,0) |  |  | Print Color for Name | [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) |  |  |
| `name_printfont_id` | numeric(10,0) |  |  | Print Font for Name | [AD_PRINTFONT](../../../source/data-model/ad/ad_printfont.md) |  |  |
| `number_printcolor_id` | numeric(10,0) |  |  | Print Color for Number | [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) |  |  |
| `number_printfont_id` | numeric(10,0) |  |  | Print Font for Number | [AD_PRINTFONT](../../../source/data-model/ad/ad_printfont.md) |  |  |
| `ad_table_id` | numeric(10,0) |  | yes | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `whereclause` | character varying(2000) |  |  | Sql WHERE |  |  |  |
| `ad_window_id` | numeric(10,0) |  |  | Window | [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  |
| `ad_form_id` | numeric(10,0) |  |  | Special Form | [AD_FORM](../../../source/data-model/ad/ad_form.md) |  |  |
| `pa_documentstatus_uu` | character varying(36) |  |  | PA_DocumentStatus_UU |  |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2025-02-22T15:13 | iD12 | `add_column` | Name_PrintColorZero_ID | IDEMPIERE-6435 |
| 2025-02-22T15:13 | iD12 | `add_column` | Name_PrintColorZero_ID | IDEMPIERE-6435 |
| 2025-02-22T15:13 | iD12 | `add_column` | AD_InfoWindow_ID | IDEMPIERE-6435 |
| 2025-02-22T15:13 | iD12 | `add_constraint` |  | IDEMPIERE-6435 |
| 2025-02-22T15:13 | iD12 | `add_constraint` |  | IDEMPIERE-6435 |
| 2025-02-22T15:13 | iD12 | `add_constraint` |  | IDEMPIERE-6435 |
| 2025-02-22T15:13 | iD12 | `add_constraint` |  | IDEMPIERE-6435 |
| 2025-02-22T15:13 | iD12 | `add_column` | Help | IDEMPIERE-6435 |
| 2025-02-22T15:13 | iD12 | `add_column` | Help | IDEMPIERE-6435 |
| 2025-02-22T15:13 | iD12 | `add_column` | AD_FieldGroup_ID | IDEMPIERE-6435 |
| 2025-02-22T15:13 | iD12 | `add_column` | AD_FieldGroup_ID | IDEMPIERE-6435 |
| 2025-02-22T15:13 | iD12 | `add_constraint` |  | IDEMPIERE-6435 |
| 2025-02-22T15:13 | iD12 | `add_constraint` |  | IDEMPIERE-6435 |
| 2025-02-22T15:13 | iD12 | `add_constraint` |  | IDEMPIERE-6435 |
| 2025-02-22T15:13 | iD12 | `add_column` | AD_InfoWindow_ID | IDEMPIERE-6435 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.AD_FieldGroup_ID` | unexplained |
| `model_column_missing` | `columns.AD_InfoWindow_ID` | unexplained |
| `model_column_missing` | `columns.AD_Process_ID` | unexplained |
| `model_column_missing` | `columns.Help` | unexplained |
| `model_column_missing` | `columns.IsHideWhenZero` | unexplained |
| `model_column_missing` | `columns.Name_PrintColorZero_ID` | unexplained |

## Notes

<!-- ekos:manual id="table.pa_documentstatus.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
