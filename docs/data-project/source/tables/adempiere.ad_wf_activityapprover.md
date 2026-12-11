---
title: "ADEMPIERE.AD_WF_ACTIVITYAPPROVER"
order: 318
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0d05d3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_WF_ACTIVITYAPPROVER

<!-- ekos:manual id="source-adempiere.ad_wf_activityapprover" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_WF_ACTIVITYAPPROVER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `AD_WF_ACTIVITYAPPROVER_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 7 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `AD_WF_ACTIVITY_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_WF_ACTIVITY.AD_WF_ACTIVITY_ID](../../source/tables/adempiere.ad_wf_activity.md) |  |  |  |
| 11 | `AD_USER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADWFACTIVITYAPPROVER |
| → references | [ADEMPIERE.AD_WF_ACTIVITY](../../source/tables/adempiere.ad_wf_activity.md) | AD_WF_ACTIVITY_ID → AD_WF_ACTIVITY_ID | ADWFACTIVITY_ADWFACTIVITYAPPRO |

```mermaid
erDiagram
  ADEMPIERE_AD_WF_ACTIVITYAPPROVER {
    NUMBER AD_WF_ACTIVITYAPPROVER_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 AD_WF_ACTIVITYAPPROVER_UU
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_WF_ACTIVITY_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_AD_USER {
    NUMBER AD_USER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_GREETING_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_JOB_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER SALESREP_ID FK
    NUMBER BP_LOCATION_ID FK
    NUMBER R_DEFAULTMAILTEXT_ID FK
    NUMBER AD_IMAGE_ID FK
  }
  ADEMPIERE_AD_WF_ACTIVITY {
    NUMBER AD_WF_ACTIVITY_ID PK
    NUMBER AD_WF_PROCESS_ID FK
    NUMBER AD_WF_NODE_ID FK
    NUMBER AD_WF_RESPONSIBLE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_MESSAGE_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER AD_TABLE_ID FK
  }
  ADEMPIERE_AD_WF_ACTIVITYAPPROVER }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_WF_ACTIVITYAPPROVER }o--|| ADEMPIERE_AD_WF_ACTIVITY : "AD_WF_ACTIVITY_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_AD_WF_ACTIVITY }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_WF_ACTIVITYAPPROVER` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_WF_ACTIVITYAPPROVER](../../target/silver/tables/adempiere__ad_wf_activityapprover.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_WF_ACTIVITYAPPROVER_ID` | `ADEMPIERE__AD_WF_ACTIVITYAPPROVER.AD_WF_ACTIVITYAPPROVER_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_WF_ACTIVITYAPPROVER.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_WF_ACTIVITYAPPROVER.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_WF_ACTIVITYAPPROVER.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_WF_ACTIVITYAPPROVER.CREATEDBY` |  |  |
| `AD_WF_ACTIVITYAPPROVER_UU` | `ADEMPIERE__AD_WF_ACTIVITYAPPROVER.AD_WF_ACTIVITYAPPROVER_UU` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_WF_ACTIVITYAPPROVER.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__AD_WF_ACTIVITYAPPROVER.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_WF_ACTIVITYAPPROVER.UPDATEDBY` |  |  |
| `AD_WF_ACTIVITY_ID` | `ADEMPIERE__AD_WF_ACTIVITYAPPROVER.AD_WF_ACTIVITY_ID` |  |  |
| `AD_USER_ID` | `ADEMPIERE__AD_WF_ACTIVITYAPPROVER.AD_USER_ID` |  |  |
