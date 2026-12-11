---
title: "ADEMPIERE.AD_WF_EVENTAUDIT"
order: 321
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a350f6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_WF_EVENTAUDIT

<!-- ekos:manual id="source-adempiere.ad_wf_eventaudit" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_WF_EVENTAUDIT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `EVENTTYPE` | `CHAR(2)` | NOT NULL |  |  |  |  |  |  |
| 10 | `WFSTATE` | `CHAR(2)` | NOT NULL |  |  |  |  |  |  |
| 11 | `AD_WF_PROCESS_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_WF_PROCESS.AD_WF_PROCESS_ID](../../source/tables/adempiere.ad_wf_process.md) |  |  |  |
| 12 | `AD_WF_NODE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_WF_NODE.AD_WF_NODE_ID](../../source/tables/adempiere.ad_wf_node.md) |  |  |  |
| 13 | `AD_TABLE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  | AD_Table_ID Definition |
| 14 | `RECORD_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 15 | `AD_WF_RESPONSIBLE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_WF_RESPONSIBLE.AD_WF_RESPONSIBLE_ID](../../source/tables/adempiere.ad_wf_responsible.md) |  |  |  |
| 16 | `AD_USER_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 17 | `ELAPSEDTIMEMS` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 18 | `ATTRIBUTENAME` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 19 | `OLDVALUE` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 20 | `NEWVALUE` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 21 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 22 | `TEXTMSG` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 23 | `AD_WF_EVENTAUDIT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_ADWFEVENTAUDIT |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADWFEVENTAUDIT |
| → references | [ADEMPIERE.AD_WF_NODE](../../source/tables/adempiere.ad_wf_node.md) | AD_WF_NODE_ID → AD_WF_NODE_ID | ADWFNODE_ADWFEVENTAUDIT |
| → references | [ADEMPIERE.AD_WF_PROCESS](../../source/tables/adempiere.ad_wf_process.md) | AD_WF_PROCESS_ID → AD_WF_PROCESS_ID | ADWFPROCESS_ADWFEVENTAUDIT |
| → references | [ADEMPIERE.AD_WF_RESPONSIBLE](../../source/tables/adempiere.ad_wf_responsible.md) | AD_WF_RESPONSIBLE_ID → AD_WF_RESPONSIBLE_ID | ADWFRESPONSIB_ADWFEVENTAUDIT |

```mermaid
erDiagram
  ADEMPIERE_AD_WF_EVENTAUDIT {
    NUMBER AD_WF_EVENTAUDIT_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR EVENTTYPE
    CHAR WFSTATE
    NUMBER AD_WF_PROCESS_ID FK
    NUMBER AD_WF_NODE_ID FK
    NUMBER AD_TABLE_ID FK "AD_Table_ID Definition"
    NUMBER RECORD_ID
    NUMBER AD_WF_RESPONSIBLE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER ELAPSEDTIMEMS
    VARCHAR2 ATTRIBUTENAME
    VARCHAR2 OLDVALUE
    VARCHAR2 NEWVALUE
    VARCHAR2 DESCRIPTION
    VARCHAR2 TEXTMSG
    VARCHAR2 AD_WF_EVENTAUDIT_UU
  }
  ADEMPIERE_AD_TABLE {
    NUMBER AD_TABLE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER PO_WINDOW_ID FK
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
  ADEMPIERE_AD_WF_PROCESS {
    NUMBER AD_WF_PROCESS_ID PK,FK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER AD_WF_RESPONSIBLE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_MESSAGE_ID FK
    NUMBER AD_TABLE_ID FK
  }
  ADEMPIERE_AD_WF_RESPONSIBLE {
    NUMBER AD_WF_RESPONSIBLE_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_ROLE_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_WF_EVENTAUDIT }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_WF_EVENTAUDIT }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_WF_EVENTAUDIT }o--|| ADEMPIERE_AD_WF_NODE : "AD_WF_NODE_ID"
  ADEMPIERE_AD_WF_EVENTAUDIT }o--|| ADEMPIERE_AD_WF_PROCESS : "AD_WF_PROCESS_ID"
  ADEMPIERE_AD_WF_EVENTAUDIT }o--|| ADEMPIERE_AD_WF_RESPONSIBLE : "AD_WF_RESPONSIBLE_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_AD_WF_NODE }o--o| ADEMPIERE_AD_WF_RESPONSIBLE : "AD_WF_RESPONSIBLE_ID"
  ADEMPIERE_AD_WF_PROCESS }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_WF_PROCESS }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_WF_PROCESS }o--|| ADEMPIERE_AD_WF_PROCESS : "AD_WF_PROCESS_ID"
  ADEMPIERE_AD_WF_PROCESS }o--|| ADEMPIERE_AD_WF_RESPONSIBLE : "AD_WF_RESPONSIBLE_ID"
  ADEMPIERE_AD_WF_RESPONSIBLE }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_WF_EVENTAUDIT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_WF_EVENTAUDIT](../../target/silver/tables/adempiere__ad_wf_eventaudit.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_WF_EVENTAUDIT_ID` | `ADEMPIERE__AD_WF_EVENTAUDIT.AD_WF_EVENTAUDIT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_WF_EVENTAUDIT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_WF_EVENTAUDIT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_WF_EVENTAUDIT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_WF_EVENTAUDIT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_WF_EVENTAUDIT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_WF_EVENTAUDIT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_WF_EVENTAUDIT.UPDATEDBY` |  |  |
| `EVENTTYPE` | `ADEMPIERE__AD_WF_EVENTAUDIT.EVENTTYPE` |  |  |
| `WFSTATE` | `ADEMPIERE__AD_WF_EVENTAUDIT.WFSTATE` |  |  |
| `AD_WF_PROCESS_ID` | `ADEMPIERE__AD_WF_EVENTAUDIT.AD_WF_PROCESS_ID` |  |  |
| `AD_WF_NODE_ID` | `ADEMPIERE__AD_WF_EVENTAUDIT.AD_WF_NODE_ID` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_WF_EVENTAUDIT.AD_TABLE_ID` |  |  |
| `RECORD_ID` | `ADEMPIERE__AD_WF_EVENTAUDIT.RECORD_ID` |  |  |
| `AD_WF_RESPONSIBLE_ID` | `ADEMPIERE__AD_WF_EVENTAUDIT.AD_WF_RESPONSIBLE_ID` |  |  |
| `AD_USER_ID` | `ADEMPIERE__AD_WF_EVENTAUDIT.AD_USER_ID` |  |  |
| `ELAPSEDTIMEMS` | `ADEMPIERE__AD_WF_EVENTAUDIT.ELAPSEDTIMEMS` |  |  |
| `ATTRIBUTENAME` | `ADEMPIERE__AD_WF_EVENTAUDIT.ATTRIBUTENAME` |  |  |
| `OLDVALUE` | `ADEMPIERE__AD_WF_EVENTAUDIT.OLDVALUE` |  |  |
| `NEWVALUE` | `ADEMPIERE__AD_WF_EVENTAUDIT.NEWVALUE` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_WF_EVENTAUDIT.DESCRIPTION` |  |  |
| `TEXTMSG` | `ADEMPIERE__AD_WF_EVENTAUDIT.TEXTMSG` |  |  |
| `AD_WF_EVENTAUDIT_UU` | `ADEMPIERE__AD_WF_EVENTAUDIT.AD_WF_EVENTAUDIT_UU` |  |  |
