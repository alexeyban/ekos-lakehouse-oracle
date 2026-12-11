---
title: "ADEMPIERE.AD_WF_NODE_TRL"
order: 326
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.999c56
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_WF_NODE_TRL

<!-- ekos:manual id="source-adempiere.ad_wf_node_trl" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_LANGUAGE` | `VARCHAR2(6 CHAR)` | NOT NULL |  | PK | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) |  |  |  |
| 2 | `AD_WF_NODE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_WF_NODE.AD_WF_NODE_ID](../../source/tables/adempiere.ad_wf_node.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 12 | `ISTRANSLATED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `AD_WF_NODE_TRL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 14 | `HELP` | `CLOB` | null |  |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | AD_LANGUAGE_WFNODETRL |
| → references | [ADEMPIERE.AD_WF_NODE](../../source/tables/adempiere.ad_wf_node.md) | AD_WF_NODE_ID → AD_WF_NODE_ID | AD_WFNODETRL |

```mermaid
erDiagram
  ADEMPIERE_AD_WF_NODE_TRL {
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_WF_NODE_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    CHAR ISTRANSLATED
    VARCHAR2 AD_WF_NODE_TRL_UU
    CLOB HELP
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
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
  ADEMPIERE_AD_WF_NODE_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_AD_WF_NODE_TRL }o--|| ADEMPIERE_AD_WF_NODE : "AD_WF_NODE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_WF_NODE_TRL` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 262 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__AD_WF_NODE_TRL](../../target/silver/tables/adempiere__ad_wf_node_trl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_LANGUAGE` | `ADEMPIERE__AD_WF_NODE_TRL.AD_LANGUAGE` |  |  |
| `AD_WF_NODE_ID` | `ADEMPIERE__AD_WF_NODE_TRL.AD_WF_NODE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_WF_NODE_TRL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_WF_NODE_TRL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_WF_NODE_TRL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_WF_NODE_TRL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_WF_NODE_TRL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_WF_NODE_TRL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_WF_NODE_TRL.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_WF_NODE_TRL.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_WF_NODE_TRL.DESCRIPTION` |  |  |
| `ISTRANSLATED` | `ADEMPIERE__AD_WF_NODE_TRL.ISTRANSLATED` |  |  |
| `AD_WF_NODE_TRL_UU` | `ADEMPIERE__AD_WF_NODE_TRL.AD_WF_NODE_TRL_UU` |  |  |
| `HELP` | `ADEMPIERE__AD_WF_NODE_TRL.HELP` |  |  |
