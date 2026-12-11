---
title: "ADEMPIERE.AD_WIZARDPROCESS"
order: 333
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.bf966e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_WIZARDPROCESS

<!-- ekos:manual id="source-adempiere.ad_wizardprocess" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_WF_NODE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_WF_NODE.AD_WF_NODE_ID](../../source/tables/adempiere.ad_wf_node.md) |  |  |  |
| 4 | `AD_WIZARDPROCESS_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 5 | `AD_WIZARDPROCESS_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `NOTE` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 10 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 11 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `WIZARDSTATUS` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 13 | `AD_USER_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADWIZARDPROCESS |
| → references | [ADEMPIERE.AD_WF_NODE](../../source/tables/adempiere.ad_wf_node.md) | AD_WF_NODE_ID → AD_WF_NODE_ID | ADWFNODE_ADWIZARDPROCESS |

```mermaid
erDiagram
  ADEMPIERE_AD_WIZARDPROCESS {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_WF_NODE_ID FK
    NUMBER AD_WIZARDPROCESS_ID PK
    VARCHAR2 AD_WIZARDPROCESS_UU
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    VARCHAR2 NOTE
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR WIZARDSTATUS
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
  ADEMPIERE_AD_WF_NODE {
    NUMBER AD_WF_NODE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER WORKFLOW_ID FK
    NUMBER AD_TASK_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_FORM_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_WF_BLOCK_ID FK
    NUMBER AD_WF_RESPONSIBLE_ID FK
    NUMBER AD_IMAGE_ID FK
    NUMBER AD_COLUMN_ID FK
    NUMBER R_MAILTEXT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER S_RESOURCE_ID FK
    NUMBER AD_CTXHELP_ID FK
    NUMBER AD_INFOWINDOW_ID FK
  }
  ADEMPIERE_AD_WIZARDPROCESS }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_WIZARDPROCESS }o--|| ADEMPIERE_AD_WF_NODE : "AD_WF_NODE_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_WIZARDPROCESS` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_WIZARDPROCESS](../../target/silver/tables/adempiere__ad_wizardprocess.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_WIZARDPROCESS.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_WIZARDPROCESS.AD_ORG_ID` |  |  |
| `AD_WF_NODE_ID` | `ADEMPIERE__AD_WIZARDPROCESS.AD_WF_NODE_ID` |  |  |
| `AD_WIZARDPROCESS_ID` | `ADEMPIERE__AD_WIZARDPROCESS.AD_WIZARDPROCESS_ID` |  |  |
| `AD_WIZARDPROCESS_UU` | `ADEMPIERE__AD_WIZARDPROCESS.AD_WIZARDPROCESS_UU` |  |  |
| `CREATED` | `ADEMPIERE__AD_WIZARDPROCESS.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_WIZARDPROCESS.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_WIZARDPROCESS.ISACTIVE` |  |  |
| `NOTE` | `ADEMPIERE__AD_WIZARDPROCESS.NOTE` |  |  |
| `UPDATED` | `ADEMPIERE__AD_WIZARDPROCESS.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_WIZARDPROCESS.UPDATEDBY` |  |  |
| `WIZARDSTATUS` | `ADEMPIERE__AD_WIZARDPROCESS.WIZARDSTATUS` |  |  |
| `AD_USER_ID` | `ADEMPIERE__AD_WIZARDPROCESS.AD_USER_ID` |  |  |
