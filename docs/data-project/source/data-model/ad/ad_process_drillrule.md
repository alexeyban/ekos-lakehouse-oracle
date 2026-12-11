---
title: "AD_PROCESS_DRILLRULE"
order: 130
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.dd77e1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_PROCESS_DRILLRULE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Process_DrillRule`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_process_drillrule_id` | numeric(10,0) | PK | yes | Drill Rule |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(255) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `showhelp` | character(1) |  |  | Show Help |  |  |  |
| `ad_process_id` | numeric(10,0) |  | yes | Process | [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  |
| `ad_table_id` | numeric(10,0) |  |  | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `ad_reportview_id` | numeric(10,0) |  |  | Report View | [AD_REPORTVIEW](../../../source/data-model/ad/ad_reportview.md) |  |  |
| `ad_printformat_id` | numeric(10,0) |  |  | Print Format | [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) |  |  |
| `ad_process_drillrule_uu` | character varying(36) |  |  | AD_Process_DrillRule_UU |  |  |  |
| `ad_process_para_id` | numeric(10,0) |  | yes | Process Parameter | [AD_PROCESS_PARA](../../../source/data-model/ad/ad_process_para.md) |  |  |
| `isvalid` | character(1) |  | yes | Valid |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_process_drillrule.ad_process_drillrule_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_process_drillrule.ad_process_drillrule_isvalid_check` | `isvalid = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | ad_process_drillrule.ad_printformat_id → ad_printformat.ad_printformat_id | NO ACTION |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_process_drillrule.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_PROCESS_PARA](../../../source/data-model/ad/ad_process_para.md) | ad_process_drillrule.ad_process_para_id → ad_process_para.ad_process_para_id | NO ACTION |
| [AD_REPORTVIEW](../../../source/data-model/ad/ad_reportview.md) | ad_process_drillrule.ad_reportview_id → ad_reportview.ad_reportview_id | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_process_drillrule.ad_table_id → ad_table.ad_table_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_PROCESS_DRILLRULE_PARA](../../../source/data-model/ad/ad_process_drillrule_para.md) | ad_process_drillrule_para.AD_Process_DrillRule_ID → ad_process_drillrule.ad_process_drillrule_id |  |
| [AD_PROCESS_DRILLRULE_PARA](../../../source/data-model/ad/ad_process_drillrule_para.md) | ad_process_drillrule_para.ad_process_drillrule_id → ad_process_drillrule.ad_process_drillrule_id | NO ACTION |
| [AD_PROCESS_DRILLRULE_TRL](../../../source/data-model/ad/ad_process_drillrule_trl.md) | ad_process_drillrule_trl.ad_process_drillrule_id → ad_process_drillrule.ad_process_drillrule_id | CASCADE |
| [AD_PROCESS_DRILLRULE_TRL](../../../source/data-model/ad/ad_process_drillrule_trl.md) | ad_process_drillrule_trl.AD_Process_DrillRule_ID → ad_process_drillrule.ad_process_drillrule_id |  |

```mermaid
erDiagram
  AD_PRINTFORMAT ||--o{ AD_PROCESS_DRILLRULE : ""
  AD_PROCESS ||--o{ AD_PROCESS_DRILLRULE : ""
  AD_PROCESS_DRILLRULE ||--o{ AD_PROCESS_DRILLRULE_PARA : ""
  AD_PROCESS_DRILLRULE ||--o{ AD_PROCESS_DRILLRULE_TRL : ""
  AD_PROCESS_PARA ||--o{ AD_PROCESS_DRILLRULE : ""
  AD_REPORTVIEW ||--o{ AD_PROCESS_DRILLRULE : ""
  AD_TABLE ||--o{ AD_PROCESS_DRILLRULE : ""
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

54 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-01-09T15:02 | iD10 | `add_column` | IsValid | IDEMPIERE-5538 |
| 2023-01-09T15:02 | iD10 | `add_column` | IsValid | IDEMPIERE-5538 |
| 2022-12-23T12:08 | iD10 | `modify_column` | Name | IDEMPIERE-5302 |
| 2022-12-23T12:08 | iD10 | `modify_column` | Name | IDEMPIERE-5302 |
| 2022-07-08T17:47 | iD10 | `add_column` | Created | IDEMPIERE-5302 |
| 2022-07-08T17:47 | iD10 | `add_column` | AD_Client_ID | IDEMPIERE-5302 |
| 2022-07-08T17:47 | iD10 | `add_column` | AD_Process_ID | IDEMPIERE-5302 |
| 2022-07-08T17:47 | iD10 | `add_column` | IsActive | IDEMPIERE-5302 |
| 2022-07-08T17:47 | iD10 | `add_column` | AD_PrintFormat_ID | IDEMPIERE-5302 |
| 2022-07-08T17:47 | iD10 | `add_constraint` |  | IDEMPIERE-5302 |
| 2022-07-08T17:47 | iD10 | `add_constraint` |  | IDEMPIERE-5302 |
| 2022-07-08T17:47 | iD10 | `add_constraint` |  | IDEMPIERE-5302 |
| 2022-07-08T17:47 | iD10 | `add_constraint` |  | IDEMPIERE-5302 |
| 2022-07-08T17:47 | iD10 | `add_column` | ShowHelp | IDEMPIERE-5302 |
| 2022-07-08T17:47 | iD10 | `modify_column` | AD_ReportView_ID | IDEMPIERE-5302 |

## Notes

<!-- ekos:manual id="table.ad_process_drillrule.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
