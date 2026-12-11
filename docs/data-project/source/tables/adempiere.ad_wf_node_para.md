---
title: "ADEMPIERE.AD_WF_NODE_PARA"
order: 325
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.b1c946
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_WF_NODE_PARA

<!-- ekos:manual id="source-adempiere.ad_wf_node_para" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_WF_NODE_PARA_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `AD_WF_NODE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_WF_NODE.AD_WF_NODE_ID](../../source/tables/adempiere.ad_wf_node.md) |  |  |  |
| 10 | `ATTRIBUTENAME` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 11 | `AD_PROCESS_PARA_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_PROCESS_PARA.AD_PROCESS_PARA_ID](../../source/tables/adempiere.ad_process_para.md) |  |  |  |
| 12 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 13 | `ATTRIBUTEVALUE` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 14 | `ENTITYTYPE` | `VARCHAR2(40 CHAR)` | NOT NULL | yes |  | [ADEMPIERE.AD_ENTITYTYPE.ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) |  |  |  |
| 15 | `AD_WF_NODE_PARA_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_PROCESS_PARA](../../source/tables/adempiere.ad_process_para.md) | AD_PROCESS_PARA_ID → AD_PROCESS_PARA_ID | ADPROCESSPARA_ADWFNODEPARA |
| → references | [ADEMPIERE.AD_WF_NODE](../../source/tables/adempiere.ad_wf_node.md) | AD_WF_NODE_ID → AD_WF_NODE_ID | ADWFNODE_ADWFNODEPARA |
| → references | [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) | ENTITYTYPE → ENTITYTYPE | ENTITYT_ADWFNODEPARA |

```mermaid
erDiagram
  ADEMPIERE_AD_WF_NODE_PARA {
    NUMBER AD_WF_NODE_PARA_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_WF_NODE_ID FK
    VARCHAR2 ATTRIBUTENAME
    NUMBER AD_PROCESS_PARA_ID FK
    VARCHAR2 DESCRIPTION
    VARCHAR2 ATTRIBUTEVALUE
    VARCHAR2 ENTITYTYPE FK
    VARCHAR2 AD_WF_NODE_PARA_UU
  }
  ADEMPIERE_AD_PROCESS_PARA {
    NUMBER AD_PROCESS_PARA_ID PK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER AD_ELEMENT_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_FIELDGROUP_ID FK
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
  ADEMPIERE_AD_WF_NODE_PARA }o--o| ADEMPIERE_AD_PROCESS_PARA : "AD_PROCESS_PARA_ID"
  ADEMPIERE_AD_WF_NODE_PARA }o--|| ADEMPIERE_AD_WF_NODE : "AD_WF_NODE_ID"
  ADEMPIERE_AD_WF_NODE_PARA }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_PROCESS_PARA }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_WF_NODE }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_WF_NODE_PARA` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 1 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__AD_WF_NODE_PARA](../../target/silver/tables/adempiere__ad_wf_node_para.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_WF_NODE_PARA_ID` | `ADEMPIERE__AD_WF_NODE_PARA.AD_WF_NODE_PARA_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_WF_NODE_PARA.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_WF_NODE_PARA.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_WF_NODE_PARA.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_WF_NODE_PARA.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_WF_NODE_PARA.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_WF_NODE_PARA.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_WF_NODE_PARA.UPDATEDBY` |  |  |
| `AD_WF_NODE_ID` | `ADEMPIERE__AD_WF_NODE_PARA.AD_WF_NODE_ID` |  |  |
| `ATTRIBUTENAME` | `ADEMPIERE__AD_WF_NODE_PARA.ATTRIBUTENAME` |  |  |
| `AD_PROCESS_PARA_ID` | `ADEMPIERE__AD_WF_NODE_PARA.AD_PROCESS_PARA_ID` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_WF_NODE_PARA.DESCRIPTION` |  |  |
| `ATTRIBUTEVALUE` | `ADEMPIERE__AD_WF_NODE_PARA.ATTRIBUTEVALUE` |  |  |
| `ENTITYTYPE` | `ADEMPIERE__AD_WF_NODE_PARA.ENTITYTYPE` |  |  |
| `AD_WF_NODE_PARA_UU` | `ADEMPIERE__AD_WF_NODE_PARA.AD_WF_NODE_PARA_UU` |  |  |
