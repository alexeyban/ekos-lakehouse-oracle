---
title: "ADEMPIERE.ASP_TASK"
order: 353
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.f1b2e1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.ASP_TASK

<!-- ekos:manual id="source-adempiere.asp_task" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 3 | `AD_TASK_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TASK.AD_TASK_ID](../../source/tables/adempiere.ad_task.md) |  |  |  |
| 4 | `ASP_LEVEL_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.ASP_LEVEL.ASP_LEVEL_ID](../../source/tables/adempiere.asp_level.md) |  |  |  |
| 5 | `ASP_STATUS` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 10 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `ASP_TASK_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 12 | `ASP_TASK_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_TASK](../../source/tables/adempiere.ad_task.md) | AD_TASK_ID → AD_TASK_ID | ADTASK_ASPTASK |
| → references | [ADEMPIERE.ASP_LEVEL](../../source/tables/adempiere.asp_level.md) | ASP_LEVEL_ID → ASP_LEVEL_ID | ASPLEVEL_ASPTASK |

```mermaid
erDiagram
  ADEMPIERE_ASP_TASK {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_TASK_ID FK
    NUMBER ASP_LEVEL_ID FK
    CHAR ASP_STATUS
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER ASP_TASK_ID PK
    VARCHAR2 ASP_TASK_UU
  }
  ADEMPIERE_AD_TASK {
    NUMBER AD_TASK_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_CTXHELP_ID FK
  }
  ADEMPIERE_ASP_LEVEL {
    NUMBER ASP_LEVEL_ID PK
    NUMBER ASP_MODULE_ID FK
  }
  ADEMPIERE_ASP_TASK }o--|| ADEMPIERE_AD_TASK : "AD_TASK_ID"
  ADEMPIERE_ASP_TASK }o--|| ADEMPIERE_ASP_LEVEL : "ASP_LEVEL_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.ASP_TASK` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__ASP_TASK](../../target/silver/tables/adempiere__asp_task.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__ASP_TASK.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__ASP_TASK.AD_ORG_ID` |  |  |
| `AD_TASK_ID` | `ADEMPIERE__ASP_TASK.AD_TASK_ID` |  |  |
| `ASP_LEVEL_ID` | `ADEMPIERE__ASP_TASK.ASP_LEVEL_ID` |  |  |
| `ASP_STATUS` | `ADEMPIERE__ASP_TASK.ASP_STATUS` |  |  |
| `CREATED` | `ADEMPIERE__ASP_TASK.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__ASP_TASK.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__ASP_TASK.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__ASP_TASK.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__ASP_TASK.UPDATEDBY` |  |  |
| `ASP_TASK_ID` | `ADEMPIERE__ASP_TASK.ASP_TASK_ID` |  |  |
| `ASP_TASK_UU` | `ADEMPIERE__ASP_TASK.ASP_TASK_UU` |  |  |
