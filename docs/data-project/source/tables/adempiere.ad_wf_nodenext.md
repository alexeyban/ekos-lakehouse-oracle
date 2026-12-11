---
title: "ADEMPIERE.AD_WF_NODENEXT"
order: 324
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.67d133
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_WF_NODENEXT

<!-- ekos:manual id="source-adempiere.ad_wf_nodenext" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_WF_NODENEXT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `AD_WF_NODE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_WF_NODE.AD_WF_NODE_ID](../../source/tables/adempiere.ad_wf_node.md) |  |  |  |
| 10 | `AD_WF_NEXT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_WF_NODE.AD_WF_NODE_ID](../../source/tables/adempiere.ad_wf_node.md) |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 12 | `SEQNO` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `ENTITYTYPE` | `VARCHAR2(40 CHAR)` | NOT NULL | yes |  | [ADEMPIERE.AD_ENTITYTYPE.ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) |  |  |  |
| 14 | `TRANSITIONCODE` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 15 | `ISSTDUSERWORKFLOW` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `AD_WF_NODENEXT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_WF_NODE](../../source/tables/adempiere.ad_wf_node.md) | AD_WF_NEXT_ID → AD_WF_NODE_ID | ADWFNODENEXT_ADWFNODENEXT |
| → references | [ADEMPIERE.AD_WF_NODE](../../source/tables/adempiere.ad_wf_node.md) | AD_WF_NODE_ID → AD_WF_NODE_ID | ADWFNODE_ADWFNODENEXT |
| → references | [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) | ENTITYTYPE → ENTITYTYPE | ENTITYT_ADWFNODENEXT |
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | WF_NODENEXTCLIENT |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | WF_NODENEXTORG |
| ← referenced by | [ADEMPIERE.AD_WF_NEXTCONDITION](../../source/tables/adempiere.ad_wf_nextcondition.md) | AD_WF_NODENEXT_ID → AD_WF_NODENEXT_ID | ADWFNODENEXT_ADWFNEXTCOND |

```mermaid
erDiagram
  ADEMPIERE_AD_WF_NODENEXT {
    NUMBER AD_WF_NODENEXT_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_WF_NODE_ID FK
    NUMBER AD_WF_NEXT_ID FK
    VARCHAR2 DESCRIPTION
    NUMBER SEQNO
    VARCHAR2 ENTITYTYPE FK
    VARCHAR2 TRANSITIONCODE
    CHAR ISSTDUSERWORKFLOW
    VARCHAR2 AD_WF_NODENEXT_UU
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
  ADEMPIERE_AD_ENTITYTYPE {
    VARCHAR2 ENTITYTYPE PK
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
  ADEMPIERE_AD_WF_NEXTCONDITION {
    NUMBER AD_WF_NEXTCONDITION_ID PK
    NUMBER AD_WF_NODENEXT_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_COLUMN_ID FK
  }
  ADEMPIERE_AD_WF_NODENEXT }o--|| ADEMPIERE_AD_WF_NODE : "AD_WF_NEXT_ID"
  ADEMPIERE_AD_WF_NODENEXT }o--|| ADEMPIERE_AD_WF_NODE : "AD_WF_NODE_ID"
  ADEMPIERE_AD_WF_NODENEXT }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_WF_NODENEXT }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_WF_NODENEXT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_WF_NODE }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_WF_NODE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_WF_NODE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_WF_NEXTCONDITION }o--|| ADEMPIERE_AD_WF_NODENEXT : "AD_WF_NODENEXT_ID"
  ADEMPIERE_AD_WF_NEXTCONDITION }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_WF_NODENEXT` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 207 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__AD_WF_NODENEXT](../../target/silver/tables/adempiere__ad_wf_nodenext.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_WF_NODENEXT_ID` | `ADEMPIERE__AD_WF_NODENEXT.AD_WF_NODENEXT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_WF_NODENEXT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_WF_NODENEXT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_WF_NODENEXT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_WF_NODENEXT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_WF_NODENEXT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_WF_NODENEXT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_WF_NODENEXT.UPDATEDBY` |  |  |
| `AD_WF_NODE_ID` | `ADEMPIERE__AD_WF_NODENEXT.AD_WF_NODE_ID` |  |  |
| `AD_WF_NEXT_ID` | `ADEMPIERE__AD_WF_NODENEXT.AD_WF_NEXT_ID` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_WF_NODENEXT.DESCRIPTION` |  |  |
| `SEQNO` | `ADEMPIERE__AD_WF_NODENEXT.SEQNO` |  |  |
| `ENTITYTYPE` | `ADEMPIERE__AD_WF_NODENEXT.ENTITYTYPE` |  |  |
| `TRANSITIONCODE` | `ADEMPIERE__AD_WF_NODENEXT.TRANSITIONCODE` |  |  |
| `ISSTDUSERWORKFLOW` | `ADEMPIERE__AD_WF_NODENEXT.ISSTDUSERWORKFLOW` |  |  |
| `AD_WF_NODENEXT_UU` | `ADEMPIERE__AD_WF_NODENEXT.AD_WF_NODENEXT_UU` |  |  |
