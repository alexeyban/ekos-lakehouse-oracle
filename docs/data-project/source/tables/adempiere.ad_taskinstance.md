---
title: "ADEMPIERE.AD_TASKINSTANCE"
order: 274
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e80469
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_TASKINSTANCE

<!-- ekos:manual id="source-adempiere.ad_taskinstance" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_TASKINSTANCE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 9 | `AD_TASK_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TASK.AD_TASK_ID](../../source/tables/adempiere.ad_task.md) |  |  |  |
| 10 | `AD_TASKINSTANCE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_TASK](../../source/tables/adempiere.ad_task.md) | AD_TASK_ID → AD_TASK_ID | AD_TASK_TASKINSTANCE |
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | TASKINSTANCECLIENT |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | TASKINSTANCEORG |

```mermaid
erDiagram
  ADEMPIERE_AD_TASKINSTANCE {
    NUMBER AD_TASKINSTANCE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_TASK_ID FK
    VARCHAR2 AD_TASKINSTANCE_UU
  }
  ADEMPIERE_AD_TASK {
    NUMBER AD_TASK_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_CTXHELP_ID FK
  }
  ADEMPIERE_AD_CLIENT {
    NUMBER AD_CLIENT_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_PASSWORDRULE_ID FK
  }
  ADEMPIERE_AD_ORG {
    NUMBER AD_ORG_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
  }
  ADEMPIERE_AD_TASKINSTANCE }o--|| ADEMPIERE_AD_TASK : "AD_TASK_ID"
  ADEMPIERE_AD_TASKINSTANCE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_TASKINSTANCE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_TASK }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_TASK }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_TASKINSTANCE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_TASKINSTANCE](../../target/silver/tables/adempiere__ad_taskinstance.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_TASKINSTANCE_ID` | `ADEMPIERE__AD_TASKINSTANCE.AD_TASKINSTANCE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_TASKINSTANCE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_TASKINSTANCE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_TASKINSTANCE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_TASKINSTANCE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_TASKINSTANCE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_TASKINSTANCE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_TASKINSTANCE.UPDATEDBY` |  |  |
| `AD_TASK_ID` | `ADEMPIERE__AD_TASKINSTANCE.AD_TASK_ID` |  |  |
| `AD_TASKINSTANCE_UU` | `ADEMPIERE__AD_TASKINSTANCE.AD_TASKINSTANCE_UU` |  |  |
