---
title: "ADEMPIERE.ASP_WORKFLOW"
order: 355
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.180260
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.ASP_WORKFLOW

<!-- ekos:manual id="source-adempiere.asp_workflow" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 3 | `AD_WORKFLOW_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_WORKFLOW.AD_WORKFLOW_ID](../../source/tables/adempiere.ad_workflow.md) |  |  |  |
| 4 | `ASP_LEVEL_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.ASP_LEVEL.ASP_LEVEL_ID](../../source/tables/adempiere.asp_level.md) |  |  |  |
| 5 | `ASP_STATUS` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 10 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `ASP_WORKFLOW_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 12 | `ASP_WORKFLOW_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_WORKFLOW](../../source/tables/adempiere.ad_workflow.md) | AD_WORKFLOW_ID → AD_WORKFLOW_ID | ADWORKFLOW_ASPWORKFLOW |
| → references | [ADEMPIERE.ASP_LEVEL](../../source/tables/adempiere.asp_level.md) | ASP_LEVEL_ID → ASP_LEVEL_ID | ASPLEVEL_ASPWORKFLOW |

```mermaid
erDiagram
  ADEMPIERE_ASP_WORKFLOW {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_WORKFLOW_ID FK
    NUMBER ASP_LEVEL_ID FK
    CHAR ASP_STATUS
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER ASP_WORKFLOW_ID PK
    VARCHAR2 ASP_WORKFLOW_UU
  }
  ADEMPIERE_AD_WORKFLOW {
    NUMBER AD_WORKFLOW_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_WF_NODE_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_WF_RESPONSIBLE_ID FK
    NUMBER AD_WORKFLOWPROCESSOR_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER S_RESOURCE_ID FK
    NUMBER AD_CTXHELP_ID FK
  }
  ADEMPIERE_ASP_LEVEL {
    NUMBER ASP_LEVEL_ID PK
    NUMBER ASP_MODULE_ID FK
  }
  ADEMPIERE_ASP_WORKFLOW }o--|| ADEMPIERE_AD_WORKFLOW : "AD_WORKFLOW_ID"
  ADEMPIERE_ASP_WORKFLOW }o--|| ADEMPIERE_ASP_LEVEL : "ASP_LEVEL_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.ASP_WORKFLOW` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__ASP_WORKFLOW](../../target/silver/tables/adempiere__asp_workflow.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__ASP_WORKFLOW.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__ASP_WORKFLOW.AD_ORG_ID` |  |  |
| `AD_WORKFLOW_ID` | `ADEMPIERE__ASP_WORKFLOW.AD_WORKFLOW_ID` |  |  |
| `ASP_LEVEL_ID` | `ADEMPIERE__ASP_WORKFLOW.ASP_LEVEL_ID` |  |  |
| `ASP_STATUS` | `ADEMPIERE__ASP_WORKFLOW.ASP_STATUS` |  |  |
| `CREATED` | `ADEMPIERE__ASP_WORKFLOW.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__ASP_WORKFLOW.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__ASP_WORKFLOW.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__ASP_WORKFLOW.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__ASP_WORKFLOW.UPDATEDBY` |  |  |
| `ASP_WORKFLOW_ID` | `ADEMPIERE__ASP_WORKFLOW.ASP_WORKFLOW_ID` |  |  |
| `ASP_WORKFLOW_UU` | `ADEMPIERE__ASP_WORKFLOW.ASP_WORKFLOW_UU` |  |  |
