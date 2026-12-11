---
title: "ADEMPIERE.PP_ORDER_WORKFLOW_TRL"
order: 873
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.66fa33
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PP_ORDER_WORKFLOW_TRL

<!-- ekos:manual id="source-adempiere.pp_order_workflow_trl" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_LANGUAGE` | `VARCHAR2(6 CHAR)` | NOT NULL |  | PK | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 7 | `HELP` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `ISTRANSLATED` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `PP_ORDER_WORKFLOW_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.PP_ORDER_WORKFLOW.PP_ORDER_WORKFLOW_ID](../../source/tables/adempiere.pp_order_workflow.md) |  |  |  |
| 12 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 13 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 14 | `PP_ORDER_WORKFLOW_TRL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGU_PPORDERWORKFLOWTRL |
| → references | [ADEMPIERE.PP_ORDER_WORKFLOW](../../source/tables/adempiere.pp_order_workflow.md) | PP_ORDER_WORKFLOW_ID → PP_ORDER_WORKFLOW_ID | PPORDERWORKFLOW_PPORDERWORKFLO |

```mermaid
erDiagram
  ADEMPIERE_PP_ORDER_WORKFLOW_TRL {
    NUMBER AD_CLIENT_ID
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    CHAR ISACTIVE
    CHAR ISTRANSLATED
    VARCHAR2 NAME
    NUMBER PP_ORDER_WORKFLOW_ID PK,FK
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 PP_ORDER_WORKFLOW_TRL_UU
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
  }
  ADEMPIERE_PP_ORDER_WORKFLOW {
    NUMBER AD_TABLE_ID FK
    NUMBER AD_WF_NODE_ID FK
    NUMBER AD_WF_RESPONSIBLE_ID FK
    NUMBER AD_WORKFLOWPROCESSOR_ID FK
    NUMBER AD_WORKFLOW_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER PP_ORDER_ID FK
    NUMBER PP_ORDER_NODE_ID FK
    NUMBER PP_ORDER_WORKFLOW_ID PK
    NUMBER S_RESOURCE_ID FK
  }
  ADEMPIERE_PP_ORDER_WORKFLOW_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_PP_ORDER_WORKFLOW_TRL }o--|| ADEMPIERE_PP_ORDER_WORKFLOW : "PP_ORDER_WORKFLOW_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PP_ORDER_WORKFLOW_TRL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PP_ORDER_WORKFLOW_TRL](../../target/silver/tables/adempiere__pp_order_workflow_trl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__PP_ORDER_WORKFLOW_TRL.AD_CLIENT_ID` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__PP_ORDER_WORKFLOW_TRL.AD_LANGUAGE` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PP_ORDER_WORKFLOW_TRL.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__PP_ORDER_WORKFLOW_TRL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PP_ORDER_WORKFLOW_TRL.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__PP_ORDER_WORKFLOW_TRL.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__PP_ORDER_WORKFLOW_TRL.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__PP_ORDER_WORKFLOW_TRL.ISACTIVE` |  |  |
| `ISTRANSLATED` | `ADEMPIERE__PP_ORDER_WORKFLOW_TRL.ISTRANSLATED` |  |  |
| `NAME` | `ADEMPIERE__PP_ORDER_WORKFLOW_TRL.NAME` |  |  |
| `PP_ORDER_WORKFLOW_ID` | `ADEMPIERE__PP_ORDER_WORKFLOW_TRL.PP_ORDER_WORKFLOW_ID` |  |  |
| `UPDATED` | `ADEMPIERE__PP_ORDER_WORKFLOW_TRL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PP_ORDER_WORKFLOW_TRL.UPDATEDBY` |  |  |
| `PP_ORDER_WORKFLOW_TRL_UU` | `ADEMPIERE__PP_ORDER_WORKFLOW_TRL.PP_ORDER_WORKFLOW_TRL_UU` |  |  |
