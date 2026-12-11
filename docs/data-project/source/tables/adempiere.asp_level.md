---
title: "ADEMPIERE.ASP_LEVEL"
order: 347
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.312e05
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.ASP_LEVEL

<!-- ekos:manual id="source-adempiere.asp_level" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 3 | `ASP_LEVEL_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 4 | `ASP_MODULE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.ASP_MODULE.ASP_MODULE_ID](../../source/tables/adempiere.asp_module.md) |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 8 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 9 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 12 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 13 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 14 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 15 | `ASP_LEVEL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.ASP_MODULE](../../source/tables/adempiere.asp_module.md) | ASP_MODULE_ID → ASP_MODULE_ID | ASPMODULE_ASPLEVEL |
| ← referenced by | [ADEMPIERE.ASP_CLIENTLEVEL](../../source/tables/adempiere.asp_clientlevel.md) | ASP_LEVEL_ID → ASP_LEVEL_ID | ASPLEVEL_ASPCLIENTLEVEL |
| ← referenced by | [ADEMPIERE.ASP_FORM](../../source/tables/adempiere.asp_form.md) | ASP_LEVEL_ID → ASP_LEVEL_ID | ASPLEVEL_ASPFORM |
| ← referenced by | [ADEMPIERE.ASP_PROCESS](../../source/tables/adempiere.asp_process.md) | ASP_LEVEL_ID → ASP_LEVEL_ID | ASPLEVEL_ASPPROCESS |
| ← referenced by | [ADEMPIERE.ASP_REF_LIST](../../source/tables/adempiere.asp_ref_list.md) | ASP_LEVEL_ID → ASP_LEVEL_ID | ASPLEVEL_ASPREFLIST |
| ← referenced by | [ADEMPIERE.ASP_TASK](../../source/tables/adempiere.asp_task.md) | ASP_LEVEL_ID → ASP_LEVEL_ID | ASPLEVEL_ASPTASK |
| ← referenced by | [ADEMPIERE.ASP_WINDOW](../../source/tables/adempiere.asp_window.md) | ASP_LEVEL_ID → ASP_LEVEL_ID | ASPLEVEL_ASPWINDOW |
| ← referenced by | [ADEMPIERE.ASP_WORKFLOW](../../source/tables/adempiere.asp_workflow.md) | ASP_LEVEL_ID → ASP_LEVEL_ID | ASPLEVEL_ASPWORKFLOW |

```mermaid
erDiagram
  ADEMPIERE_ASP_LEVEL {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER ASP_LEVEL_ID PK
    NUMBER ASP_MODULE_ID FK
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    CHAR ISACTIVE
    VARCHAR2 NAME
    CHAR PROCESSING
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 VALUE
    VARCHAR2 ASP_LEVEL_UU
  }
  ADEMPIERE_ASP_MODULE {
    NUMBER ASP_MODULE_ID PK
  }
  ADEMPIERE_ASP_CLIENTLEVEL {
    NUMBER ASP_CLIENTLEVEL_ID PK
    NUMBER ASP_LEVEL_ID FK
    NUMBER ASP_MODULE_ID FK
  }
  ADEMPIERE_ASP_FORM {
    NUMBER AD_FORM_ID FK
    NUMBER ASP_LEVEL_ID FK
    NUMBER ASP_FORM_ID PK
  }
  ADEMPIERE_ASP_PROCESS {
    NUMBER AD_PROCESS_ID FK
    NUMBER ASP_LEVEL_ID FK
    NUMBER ASP_PROCESS_ID PK
  }
  ADEMPIERE_ASP_REF_LIST {
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REF_LIST_ID FK
    NUMBER ASP_LEVEL_ID FK
    NUMBER ASP_REF_LIST_ID PK
  }
  ADEMPIERE_ASP_TASK {
    NUMBER AD_TASK_ID FK
    NUMBER ASP_LEVEL_ID FK
    NUMBER ASP_TASK_ID PK
  }
  ADEMPIERE_ASP_WINDOW {
    NUMBER AD_WINDOW_ID FK
    NUMBER ASP_LEVEL_ID FK
    NUMBER ASP_WINDOW_ID PK
  }
  ADEMPIERE_ASP_WORKFLOW {
    NUMBER AD_WORKFLOW_ID FK
    NUMBER ASP_LEVEL_ID FK
    NUMBER ASP_WORKFLOW_ID PK
  }
  ADEMPIERE_ASP_LEVEL }o--|| ADEMPIERE_ASP_MODULE : "ASP_MODULE_ID"
  ADEMPIERE_ASP_CLIENTLEVEL }o--|| ADEMPIERE_ASP_LEVEL : "ASP_LEVEL_ID"
  ADEMPIERE_ASP_CLIENTLEVEL }o--|| ADEMPIERE_ASP_MODULE : "ASP_MODULE_ID"
  ADEMPIERE_ASP_FORM }o--|| ADEMPIERE_ASP_LEVEL : "ASP_LEVEL_ID"
  ADEMPIERE_ASP_PROCESS }o--|| ADEMPIERE_ASP_LEVEL : "ASP_LEVEL_ID"
  ADEMPIERE_ASP_REF_LIST }o--|| ADEMPIERE_ASP_LEVEL : "ASP_LEVEL_ID"
  ADEMPIERE_ASP_TASK }o--|| ADEMPIERE_ASP_LEVEL : "ASP_LEVEL_ID"
  ADEMPIERE_ASP_WINDOW }o--|| ADEMPIERE_ASP_LEVEL : "ASP_LEVEL_ID"
  ADEMPIERE_ASP_WORKFLOW }o--|| ADEMPIERE_ASP_LEVEL : "ASP_LEVEL_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.ASP_LEVEL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__ASP_LEVEL](../../target/silver/tables/adempiere__asp_level.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__ASP_LEVEL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__ASP_LEVEL.AD_ORG_ID` |  |  |
| `ASP_LEVEL_ID` | `ADEMPIERE__ASP_LEVEL.ASP_LEVEL_ID` |  |  |
| `ASP_MODULE_ID` | `ADEMPIERE__ASP_LEVEL.ASP_MODULE_ID` |  |  |
| `CREATED` | `ADEMPIERE__ASP_LEVEL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__ASP_LEVEL.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__ASP_LEVEL.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__ASP_LEVEL.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__ASP_LEVEL.ISACTIVE` |  |  |
| `NAME` | `ADEMPIERE__ASP_LEVEL.NAME` |  |  |
| `PROCESSING` | `ADEMPIERE__ASP_LEVEL.PROCESSING` |  |  |
| `UPDATED` | `ADEMPIERE__ASP_LEVEL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__ASP_LEVEL.UPDATEDBY` |  |  |
| `VALUE` | `ADEMPIERE__ASP_LEVEL.VALUE` |  |  |
| `ASP_LEVEL_UU` | `ADEMPIERE__ASP_LEVEL.ASP_LEVEL_UU` |  |  |
