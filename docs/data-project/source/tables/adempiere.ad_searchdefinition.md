---
title: "ADEMPIERE.AD_SEARCHDEFINITION"
order: 250
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.036922
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_SEARCHDEFINITION

<!-- ekos:manual id="source-adempiere.ad_searchdefinition" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 2 | `AD_COLUMN_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_COLUMN.AD_COLUMN_ID](../../source/tables/adempiere.ad_column.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 4 | `AD_SEARCHDEFINITION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 5 | `AD_TABLE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 6 | `AD_WINDOW_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_WINDOW.AD_WINDOW_ID](../../source/tables/adempiere.ad_window.md) |  |  |  |
| 7 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `CREATEDBY` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 9 | `DATATYPE` | `VARCHAR2(1 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `NAME` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 13 | `QUERY` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 14 | `SEARCHTYPE` | `VARCHAR2(1 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 15 | `TRANSACTIONCODE` | `VARCHAR2(8 CHAR)` | null |  |  |  |  |  |  |
| 16 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 17 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 18 | `PO_WINDOW_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_WINDOW.AD_WINDOW_ID](../../source/tables/adempiere.ad_window.md) |  |  |  |
| 19 | `ISDEFAULT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 20 | `AD_SEARCHDEFINITION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 21 | `ENTITYTYPE` | `VARCHAR2(40 CHAR)` | NOT NULL | yes |  | [ADEMPIERE.AD_ENTITYTYPE.ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) |  |  |  |
| 22 | `AD_MESSAGE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_MESSAGE.AD_MESSAGE_ID](../../source/tables/adempiere.ad_message.md) |  |  |  |
| 23 | `AD_STYLE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_STYLE.AD_STYLE_ID](../../source/tables/adempiere.ad_style.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_COLUMN](../../source/tables/adempiere.ad_column.md) | AD_COLUMN_ID → AD_COLUMN_ID | ADCOLUMN_ADSEARCHDEFINITION |
| → references | [ADEMPIERE.AD_MESSAGE](../../source/tables/adempiere.ad_message.md) | AD_MESSAGE_ID → AD_MESSAGE_ID | ADMESSAGE_ADSEARCHDEFINITION |
| → references | [ADEMPIERE.AD_STYLE](../../source/tables/adempiere.ad_style.md) | AD_STYLE_ID → AD_STYLE_ID | ADSTYLE_ADSEARCHDEFINITION |
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_ADSEARCHDEFINITION |
| → references | [ADEMPIERE.AD_WINDOW](../../source/tables/adempiere.ad_window.md) | AD_WINDOW_ID → AD_WINDOW_ID | ADWINDOW_ADSEARCHDEFINITION |
| → references | [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) | ENTITYTYPE → ENTITYTYPE | ENTITYTYPE_ADSEARCHDEFINITION |
| → references | [ADEMPIERE.AD_WINDOW](../../source/tables/adempiere.ad_window.md) | PO_WINDOW_ID → AD_WINDOW_ID | POWINDOW_ADSEARCHDEFINITION |

```mermaid
erDiagram
  ADEMPIERE_AD_SEARCHDEFINITION {
    NUMBER AD_CLIENT_ID
    NUMBER AD_COLUMN_ID FK
    NUMBER AD_ORG_ID
    NUMBER AD_SEARCHDEFINITION_ID PK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_WINDOW_ID FK
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DATATYPE
    VARCHAR2 DESCRIPTION
    CHAR ISACTIVE
    VARCHAR2 NAME
    VARCHAR2 QUERY
    VARCHAR2 SEARCHTYPE
    VARCHAR2 TRANSACTIONCODE
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER PO_WINDOW_ID FK
    CHAR ISDEFAULT
    VARCHAR2 AD_SEARCHDEFINITION_UU
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_MESSAGE_ID FK
    NUMBER AD_STYLE_ID FK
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
  ADEMPIERE_AD_MESSAGE {
    NUMBER AD_MESSAGE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_STYLE {
    NUMBER AD_STYLE_ID PK
    VARCHAR2 ENTITYTYPE FK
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
  ADEMPIERE_AD_WINDOW {
    NUMBER AD_WINDOW_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_IMAGE_ID FK
    NUMBER AD_COLOR_ID FK
  }
  ADEMPIERE_AD_ENTITYTYPE {
    VARCHAR2 ENTITYTYPE PK
  }
  ADEMPIERE_AD_SEARCHDEFINITION }o--o| ADEMPIERE_AD_COLUMN : "AD_COLUMN_ID"
  ADEMPIERE_AD_SEARCHDEFINITION }o--o| ADEMPIERE_AD_MESSAGE : "AD_MESSAGE_ID"
  ADEMPIERE_AD_SEARCHDEFINITION }o--o| ADEMPIERE_AD_STYLE : "AD_STYLE_ID"
  ADEMPIERE_AD_SEARCHDEFINITION }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_SEARCHDEFINITION }o--|| ADEMPIERE_AD_WINDOW : "AD_WINDOW_ID"
  ADEMPIERE_AD_SEARCHDEFINITION }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_SEARCHDEFINITION }o--o| ADEMPIERE_AD_WINDOW : "PO_WINDOW_ID"
  ADEMPIERE_AD_COLUMN }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_COLUMN }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_COLUMN }o--o| ADEMPIERE_AD_MESSAGE : "FKCONSTRAINTMSG_ID"
  ADEMPIERE_AD_MESSAGE }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_STYLE }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_TABLE }o--o| ADEMPIERE_AD_WINDOW : "PO_WINDOW_ID"
  ADEMPIERE_AD_TABLE }o--o| ADEMPIERE_AD_WINDOW : "AD_WINDOW_ID"
  ADEMPIERE_AD_TABLE }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_WINDOW }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_SEARCHDEFINITION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_SEARCHDEFINITION](../../target/silver/tables/adempiere__ad_searchdefinition.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_SEARCHDEFINITION.AD_CLIENT_ID` |  |  |
| `AD_COLUMN_ID` | `ADEMPIERE__AD_SEARCHDEFINITION.AD_COLUMN_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_SEARCHDEFINITION.AD_ORG_ID` |  |  |
| `AD_SEARCHDEFINITION_ID` | `ADEMPIERE__AD_SEARCHDEFINITION.AD_SEARCHDEFINITION_ID` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_SEARCHDEFINITION.AD_TABLE_ID` |  |  |
| `AD_WINDOW_ID` | `ADEMPIERE__AD_SEARCHDEFINITION.AD_WINDOW_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_SEARCHDEFINITION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_SEARCHDEFINITION.CREATEDBY` |  |  |
| `DATATYPE` | `ADEMPIERE__AD_SEARCHDEFINITION.DATATYPE` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_SEARCHDEFINITION.DESCRIPTION` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_SEARCHDEFINITION.ISACTIVE` |  |  |
| `NAME` | `ADEMPIERE__AD_SEARCHDEFINITION.NAME` |  |  |
| `QUERY` | `ADEMPIERE__AD_SEARCHDEFINITION.QUERY` |  |  |
| `SEARCHTYPE` | `ADEMPIERE__AD_SEARCHDEFINITION.SEARCHTYPE` |  |  |
| `TRANSACTIONCODE` | `ADEMPIERE__AD_SEARCHDEFINITION.TRANSACTIONCODE` |  |  |
| `UPDATED` | `ADEMPIERE__AD_SEARCHDEFINITION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_SEARCHDEFINITION.UPDATEDBY` |  |  |
| `PO_WINDOW_ID` | `ADEMPIERE__AD_SEARCHDEFINITION.PO_WINDOW_ID` |  |  |
| `ISDEFAULT` | `ADEMPIERE__AD_SEARCHDEFINITION.ISDEFAULT` |  |  |
| `AD_SEARCHDEFINITION_UU` | `ADEMPIERE__AD_SEARCHDEFINITION.AD_SEARCHDEFINITION_UU` |  |  |
| `ENTITYTYPE` | `ADEMPIERE__AD_SEARCHDEFINITION.ENTITYTYPE` |  |  |
| `AD_MESSAGE_ID` | `ADEMPIERE__AD_SEARCHDEFINITION.AD_MESSAGE_ID` |  |  |
| `AD_STYLE_ID` | `ADEMPIERE__AD_SEARCHDEFINITION.AD_STYLE_ID` |  |  |
