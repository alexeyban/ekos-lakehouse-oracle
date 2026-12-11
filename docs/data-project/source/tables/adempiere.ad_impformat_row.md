---
title: "ADEMPIERE.AD_IMPFORMAT_ROW"
order: 151
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.dc7114
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_IMPFORMAT_ROW

<!-- ekos:manual id="source-adempiere.ad_impformat_row" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_IMPFORMAT_ROW_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `AD_IMPFORMAT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_IMPFORMAT.AD_IMPFORMAT_ID](../../source/tables/adempiere.ad_impformat.md) |  |  |  |
| 10 | `SEQNO` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `AD_COLUMN_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_COLUMN.AD_COLUMN_ID](../../source/tables/adempiere.ad_column.md) |  |  |  |
| 13 | `STARTNO` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 14 | `ENDNO` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 15 | `DATATYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  | (S)tring, (N)umber, (D)ate |
| 16 | `DATAFORMAT` | `VARCHAR2(20 CHAR)` | null |  |  |  |  |  | ddMMyy - Java Date Format String |
| 17 | `DECIMALPOINT` | `CHAR(1)` | NOT NULL |  |  |  |  |  | Default . |
| 18 | `DIVIDEBY100` | `CHAR(1)` | NOT NULL | yes |  |  |  |  | If number - divide by 100 |
| 19 | `CONSTANTVALUE` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 20 | `CALLOUT` | `VARCHAR2(4000 CHAR)` | null | yes |  |  |  |  |  |
| 21 | `SCRIPT` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 22 | `AD_IMPFORMAT_ROW_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 23 | `IMPORTPREFIX` | `VARCHAR2(20 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_COLUMN](../../source/tables/adempiere.ad_column.md) | AD_COLUMN_ID → AD_COLUMN_ID | ADCOLUMN_ADIMPFORMATROW |
| → references | [ADEMPIERE.AD_IMPFORMAT](../../source/tables/adempiere.ad_impformat.md) | AD_IMPFORMAT_ID → AD_IMPFORMAT_ID | ADIMPFORMAT_ADIMPFORMATROW |

```mermaid
erDiagram
  ADEMPIERE_AD_IMPFORMAT_ROW {
    NUMBER AD_IMPFORMAT_ROW_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_IMPFORMAT_ID FK
    NUMBER SEQNO
    VARCHAR2 NAME
    NUMBER AD_COLUMN_ID FK
    NUMBER STARTNO
    NUMBER ENDNO
    CHAR DATATYPE "(S)tring, (N)umber, (D)ate"
    VARCHAR2 DATAFORMAT "ddMMyy - Java Date Format String"
    CHAR DECIMALPOINT "Default ."
    CHAR DIVIDEBY100 "If number - divide by 100"
    VARCHAR2 CONSTANTVALUE
    VARCHAR2 CALLOUT
    VARCHAR2 SCRIPT
    VARCHAR2 AD_IMPFORMAT_ROW_UU
    VARCHAR2 IMPORTPREFIX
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
  ADEMPIERE_AD_IMPFORMAT {
    NUMBER AD_IMPFORMAT_ID PK
    NUMBER AD_TABLE_ID FK
  }
  ADEMPIERE_AD_IMPFORMAT_ROW }o--|| ADEMPIERE_AD_COLUMN : "AD_COLUMN_ID"
  ADEMPIERE_AD_IMPFORMAT_ROW }o--|| ADEMPIERE_AD_IMPFORMAT : "AD_IMPFORMAT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_IMPFORMAT_ROW` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_IMPFORMAT_ROW](../../target/silver/tables/adempiere__ad_impformat_row.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_IMPFORMAT_ROW_ID` | `ADEMPIERE__AD_IMPFORMAT_ROW.AD_IMPFORMAT_ROW_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_IMPFORMAT_ROW.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_IMPFORMAT_ROW.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_IMPFORMAT_ROW.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_IMPFORMAT_ROW.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_IMPFORMAT_ROW.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_IMPFORMAT_ROW.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_IMPFORMAT_ROW.UPDATEDBY` |  |  |
| `AD_IMPFORMAT_ID` | `ADEMPIERE__AD_IMPFORMAT_ROW.AD_IMPFORMAT_ID` |  |  |
| `SEQNO` | `ADEMPIERE__AD_IMPFORMAT_ROW.SEQNO` |  |  |
| `NAME` | `ADEMPIERE__AD_IMPFORMAT_ROW.NAME` |  |  |
| `AD_COLUMN_ID` | `ADEMPIERE__AD_IMPFORMAT_ROW.AD_COLUMN_ID` |  |  |
| `STARTNO` | `ADEMPIERE__AD_IMPFORMAT_ROW.STARTNO` |  |  |
| `ENDNO` | `ADEMPIERE__AD_IMPFORMAT_ROW.ENDNO` |  |  |
| `DATATYPE` | `ADEMPIERE__AD_IMPFORMAT_ROW.DATATYPE` |  |  |
| `DATAFORMAT` | `ADEMPIERE__AD_IMPFORMAT_ROW.DATAFORMAT` |  |  |
| `DECIMALPOINT` | `ADEMPIERE__AD_IMPFORMAT_ROW.DECIMALPOINT` |  |  |
| `DIVIDEBY100` | `ADEMPIERE__AD_IMPFORMAT_ROW.DIVIDEBY100` |  |  |
| `CONSTANTVALUE` | `ADEMPIERE__AD_IMPFORMAT_ROW.CONSTANTVALUE` |  |  |
| `CALLOUT` | `ADEMPIERE__AD_IMPFORMAT_ROW.CALLOUT` |  |  |
| `SCRIPT` | `ADEMPIERE__AD_IMPFORMAT_ROW.SCRIPT` |  |  |
| `AD_IMPFORMAT_ROW_UU` | `ADEMPIERE__AD_IMPFORMAT_ROW.AD_IMPFORMAT_ROW_UU` |  |  |
| `IMPORTPREFIX` | `ADEMPIERE__AD_IMPFORMAT_ROW.IMPORTPREFIX` |  |  |
