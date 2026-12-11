---
title: "ADEMPIERE.AD_WF_NEXTCONDITION"
order: 322
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.94b942
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_WF_NEXTCONDITION

<!-- ekos:manual id="source-adempiere.ad_wf_nextcondition" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_WF_NEXTCONDITION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `AD_WF_NODENEXT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_WF_NODENEXT.AD_WF_NODENEXT_ID](../../source/tables/adempiere.ad_wf_nodenext.md) |  |  |  |
| 10 | `SEQNO` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `ENTITYTYPE` | `VARCHAR2(40 CHAR)` | NOT NULL | yes |  | [ADEMPIERE.AD_ENTITYTYPE.ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) |  |  |  |
| 12 | `ANDOR` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 13 | `AD_COLUMN_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_COLUMN.AD_COLUMN_ID](../../source/tables/adempiere.ad_column.md) |  |  |  |
| 14 | `OPERATION` | `CHAR(2)` | NOT NULL |  |  |  |  |  |  |
| 15 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 16 | `VALUE2` | `VARCHAR2(40 CHAR)` | null |  |  |  |  |  |  |
| 17 | `AD_WF_NEXTCONDITION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 18 | `SQLSTATEMENT` | `VARCHAR2(4000 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_COLUMN](../../source/tables/adempiere.ad_column.md) | AD_COLUMN_ID → AD_COLUMN_ID | ADCOLUMN_ADWFNEXTCONDITION |
| → references | [ADEMPIERE.AD_WF_NODENEXT](../../source/tables/adempiere.ad_wf_nodenext.md) | AD_WF_NODENEXT_ID → AD_WF_NODENEXT_ID | ADWFNODENEXT_ADWFNEXTCOND |
| → references | [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) | ENTITYTYPE → ENTITYTYPE | ENTITYT_ADWFNEXTCONDITION |

```mermaid
erDiagram
  ADEMPIERE_AD_WF_NEXTCONDITION {
    NUMBER AD_WF_NEXTCONDITION_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_WF_NODENEXT_ID FK
    NUMBER SEQNO
    VARCHAR2 ENTITYTYPE FK
    CHAR ANDOR
    NUMBER AD_COLUMN_ID FK
    CHAR OPERATION
    VARCHAR2 VALUE
    VARCHAR2 VALUE2
    VARCHAR2 AD_WF_NEXTCONDITION_UU
    VARCHAR2 SQLSTATEMENT
  }
  ADEMPIERE_AD_COLUMN {
    NUMBER AD_COLUMN_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER AD_ELEMENT_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_CHART_ID FK
    NUMBER PA_DASHBOARDCONTENT_ID FK
    NUMBER AD_VAL_RULE_LOOKUP_ID FK
    NUMBER AD_INFOWINDOW_ID FK
    NUMBER FKCONSTRAINTMSG_ID FK
  }
  ADEMPIERE_AD_WF_NODENEXT {
    NUMBER AD_WF_NODENEXT_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_WF_NODE_ID FK
    NUMBER AD_WF_NEXT_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_ENTITYTYPE {
    VARCHAR2 ENTITYTYPE PK
  }
  ADEMPIERE_AD_WF_NEXTCONDITION }o--o| ADEMPIERE_AD_COLUMN : "AD_COLUMN_ID"
  ADEMPIERE_AD_WF_NEXTCONDITION }o--|| ADEMPIERE_AD_WF_NODENEXT : "AD_WF_NODENEXT_ID"
  ADEMPIERE_AD_WF_NEXTCONDITION }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_COLUMN }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_WF_NODENEXT }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_WF_NEXTCONDITION` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 1 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__AD_WF_NEXTCONDITION](../../target/silver/tables/adempiere__ad_wf_nextcondition.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_WF_NEXTCONDITION_ID` | `ADEMPIERE__AD_WF_NEXTCONDITION.AD_WF_NEXTCONDITION_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_WF_NEXTCONDITION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_WF_NEXTCONDITION.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_WF_NEXTCONDITION.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_WF_NEXTCONDITION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_WF_NEXTCONDITION.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_WF_NEXTCONDITION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_WF_NEXTCONDITION.UPDATEDBY` |  |  |
| `AD_WF_NODENEXT_ID` | `ADEMPIERE__AD_WF_NEXTCONDITION.AD_WF_NODENEXT_ID` |  |  |
| `SEQNO` | `ADEMPIERE__AD_WF_NEXTCONDITION.SEQNO` |  |  |
| `ENTITYTYPE` | `ADEMPIERE__AD_WF_NEXTCONDITION.ENTITYTYPE` |  |  |
| `ANDOR` | `ADEMPIERE__AD_WF_NEXTCONDITION.ANDOR` |  |  |
| `AD_COLUMN_ID` | `ADEMPIERE__AD_WF_NEXTCONDITION.AD_COLUMN_ID` |  |  |
| `OPERATION` | `ADEMPIERE__AD_WF_NEXTCONDITION.OPERATION` |  |  |
| `VALUE` | `ADEMPIERE__AD_WF_NEXTCONDITION.VALUE` |  |  |
| `VALUE2` | `ADEMPIERE__AD_WF_NEXTCONDITION.VALUE2` |  |  |
| `AD_WF_NEXTCONDITION_UU` | `ADEMPIERE__AD_WF_NEXTCONDITION.AD_WF_NEXTCONDITION_UU` |  |  |
| `SQLSTATEMENT` | `ADEMPIERE__AD_WF_NEXTCONDITION.SQLSTATEMENT` |  |  |
