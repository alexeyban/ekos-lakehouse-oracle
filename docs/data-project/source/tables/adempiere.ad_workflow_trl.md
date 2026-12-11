---
title: "ADEMPIERE.AD_WORKFLOW_TRL"
order: 341
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.233bd9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_WORKFLOW_TRL

<!-- ekos:manual id="source-adempiere.ad_workflow_trl" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_WORKFLOW_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_WORKFLOW.AD_WORKFLOW_ID](../../source/tables/adempiere.ad_workflow.md) |  |  |  |
| 2 | `AD_LANGUAGE` | `VARCHAR2(6 CHAR)` | NOT NULL |  | PK | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) |  |  |  |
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
| 13 | `AD_WORKFLOW_TRL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 14 | `HELP` | `CLOB` | null |  |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | AD_LANGUAGE_WORKFLOWTRL |
| → references | [ADEMPIERE.AD_WORKFLOW](../../source/tables/adempiere.ad_workflow.md) | AD_WORKFLOW_ID → AD_WORKFLOW_ID | AD_WORKFLOWTRL |

```mermaid
erDiagram
  ADEMPIERE_AD_WORKFLOW_TRL {
    NUMBER AD_WORKFLOW_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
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
    VARCHAR2 AD_WORKFLOW_TRL_UU
    CLOB HELP
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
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
  ADEMPIERE_AD_WORKFLOW_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_AD_WORKFLOW_TRL }o--|| ADEMPIERE_AD_WORKFLOW : "AD_WORKFLOW_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_WORKFLOW_TRL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_WORKFLOW_TRL](../../target/silver/tables/adempiere__ad_workflow_trl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_WORKFLOW_ID` | `ADEMPIERE__AD_WORKFLOW_TRL.AD_WORKFLOW_ID` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__AD_WORKFLOW_TRL.AD_LANGUAGE` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_WORKFLOW_TRL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_WORKFLOW_TRL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_WORKFLOW_TRL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_WORKFLOW_TRL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_WORKFLOW_TRL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_WORKFLOW_TRL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_WORKFLOW_TRL.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_WORKFLOW_TRL.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_WORKFLOW_TRL.DESCRIPTION` |  |  |
| `ISTRANSLATED` | `ADEMPIERE__AD_WORKFLOW_TRL.ISTRANSLATED` |  |  |
| `AD_WORKFLOW_TRL_UU` | `ADEMPIERE__AD_WORKFLOW_TRL.AD_WORKFLOW_TRL_UU` |  |  |
| `HELP` | `ADEMPIERE__AD_WORKFLOW_TRL.HELP` |  |  |
