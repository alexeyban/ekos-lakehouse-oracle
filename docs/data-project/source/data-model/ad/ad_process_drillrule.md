---
title: "AD_PROCESS_DRILLRULE"
order: 130
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.d5e637
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_PROCESS_DRILLRULE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Process_DrillRule`, access level 6 - System - Client.

## Columns

18 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_process_drillrule_id` | Drill Rule | numeric(10,0) | PK | yes |  | Drill Rule |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(255) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record; default `NULL::character varying` |
| `showhelp` | Show Help | character(1) |  |  | `A` Ask user (for future use), `N` Don&#039;t show help, `S` Run silently - Take Defaults, [1 more](#codes) | Show Help; default `'S'::bpchar` |
| `ad_process_id` | Process | numeric(10,0) | → [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | yes |  | Process or Report |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  | Database Table information; default `NULL::numeric` |
| `ad_reportview_id` | Report View | numeric(10,0) | → [AD_REPORTVIEW](../../../source/data-model/ad/ad_reportview.md) |  |  | View used to generate this report |
| `ad_printformat_id` | Print Format | numeric(10,0) | → [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) |  |  | Data Print Format; default `NULL::numeric` |
| `ad_process_drillrule_uu` | AD_Process_DrillRule_UU | character varying(36) |  |  |  | AD_Process_DrillRule_UU; default `NULL::character varying` |
| `ad_process_para_id` | Process Parameter | numeric(10,0) | → [AD_PROCESS_PARA](../../../source/data-model/ad/ad_process_para.md) | yes |  | Process Parameter |
| `isvalid` | Valid | character(1) |  | yes | `Y` yes, `N` no | Element is valid; default `'N'::bpchar` |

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

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `SHOWHELP` | `A` | Ask user (for future use) |
| `SHOWHELP` | `N` | Don&#039;t show help |
| `SHOWHELP` | `S` | Run silently - Take Defaults |
| `SHOWHELP` | `Y` | Show Help |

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

release: iD10 (all 15 rows).

| applied | operation | column | tickets |
|---|---|---|---|
| 2023-01-09T15:02 | `add_column` | IsValid | IDEMPIERE-5538 |
| 2023-01-09T15:02 | `add_column` | IsValid | IDEMPIERE-5538 |
| 2022-12-23T12:08 | `modify_column` | Name | IDEMPIERE-5302 |
| 2022-12-23T12:08 | `modify_column` | Name | IDEMPIERE-5302 |
| 2022-07-08T17:47 | `add_column` | Created | IDEMPIERE-5302 |
| 2022-07-08T17:47 | `add_column` | AD_Client_ID | IDEMPIERE-5302 |
| 2022-07-08T17:47 | `add_column` | AD_Process_ID | IDEMPIERE-5302 |
| 2022-07-08T17:47 | `add_column` | IsActive | IDEMPIERE-5302 |
| 2022-07-08T17:47 | `add_column` | AD_PrintFormat_ID | IDEMPIERE-5302 |
| 2022-07-08T17:47 | `add_constraint` |  | IDEMPIERE-5302 |
| 2022-07-08T17:47 | `add_constraint` |  | IDEMPIERE-5302 |
| 2022-07-08T17:47 | `add_constraint` |  | IDEMPIERE-5302 |
| 2022-07-08T17:47 | `add_constraint` |  | IDEMPIERE-5302 |
| 2022-07-08T17:47 | `add_column` | ShowHelp | IDEMPIERE-5302 |
| 2022-07-08T17:47 | `modify_column` | AD_ReportView_ID | IDEMPIERE-5302 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_process_drillrule.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
