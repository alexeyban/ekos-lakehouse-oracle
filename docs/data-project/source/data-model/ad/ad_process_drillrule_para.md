---
title: "AD_PROCESS_DRILLRULE_PARA"
order: 131
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.cf217c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_PROCESS_DRILLRULE_PARA

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Process_DrillRule_Para`, access level 6 - System - Client.

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_process_drillrule_id` | Drill Rule | numeric(10,0) | PK → [AD_PROCESS_DRILLRULE](../../../source/data-model/ad/ad_process_drillrule.md) | yes | Drill Rule |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `parameterdefault` | Default Parameter | character varying(255) |  |  | Default value of the parameter; default `NULL::character varying` |
| `description` | Description | character varying(255) |  |  | Optional short description of the record; default `NULL::character varying` |
| `ad_process_drillrule_para_uu` | AD_Process_DrillRule_Para_UU | character varying(36) |  |  | AD_Process_DrillRule_Para_UU; default `NULL::character varying` |
| `parametertodefault` | Default To Parameter | character varying(255) |  |  | Default value of the to parameter; default `NULL::character varying` |
| `ad_process_para_id` | Process Parameter | numeric(10,0) | PK → [AD_PROCESS_PARA](../../../source/data-model/ad/ad_process_para.md) | yes | Process Parameter |

values is given for 1 of 13 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `ad_process_drillrule_para.ad_process_drillrule_para_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_PROCESS_DRILLRULE](../../../source/data-model/ad/ad_process_drillrule.md) | ad_process_drillrule_para.AD_Process_DrillRule_ID → ad_process_drillrule.ad_process_drillrule_id |  |
| [AD_PROCESS_DRILLRULE](../../../source/data-model/ad/ad_process_drillrule.md) | ad_process_drillrule_para.ad_process_drillrule_id → ad_process_drillrule.ad_process_drillrule_id | NO ACTION |
| [AD_PROCESS_PARA](../../../source/data-model/ad/ad_process_para.md) | ad_process_drillrule_para.ad_process_para_id → ad_process_para.ad_process_para_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_PROCESS_DRILLRULE ||--o{ AD_PROCESS_DRILLRULE_PARA : ""
  AD_PROCESS_PARA ||--o{ AD_PROCESS_DRILLRULE_PARA : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_app**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

34 change(s); the latest:

release: iD10 (all 15 rows).

tickets: IDEMPIERE-5302 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2022-12-23T10:59 | `add_constraint` |  |
| 2022-12-23T10:59 | `add_constraint` |  |
| 2022-07-08T17:47 | `add_column` | AD_Client_ID |
| 2022-07-08T17:47 | `add_column` | Updated |
| 2022-07-08T17:47 | `add_column` | AD_Org_ID |
| 2022-07-08T17:47 | `add_constraint` |  |
| 2022-07-08T17:47 | `add_column` | IsActive |
| 2022-07-08T17:47 | `add_column` | Created |
| 2022-07-08T17:47 | `add_constraint` |  |
| 2022-07-08T17:47 | `add_column` | AD_Process_Para_ID |
| 2022-07-08T17:47 | `add_column` | AD_Client_ID |
| 2022-07-08T17:47 | `add_constraint` |  |
| 2022-07-08T17:47 | `add_column` | Description |
| 2022-07-08T17:47 | `add_column` | AD_Org_ID |
| 2022-07-08T17:47 | `add_column` | UpdatedBy |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_process_drillrule_para.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
