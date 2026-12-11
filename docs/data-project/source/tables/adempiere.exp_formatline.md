---
title: "ADEMPIERE.EXP_FORMATLINE"
order: 646
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.be3406
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.EXP_FORMATLINE

<!-- ekos:manual id="source-adempiere.exp_formatline" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `EXP_FORMATLINE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 12 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 13 | `EXP_FORMAT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.EXP_FORMAT.EXP_FORMAT_ID](../../source/tables/adempiere.exp_format.md) |  |  |  |
| 14 | `POSITION` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 15 | `ISMANDATORY` | `CHAR(1)` | null |  |  |  |  |  |  |
| 16 | `TYPE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 17 | `AD_COLUMN_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_COLUMN.AD_COLUMN_ID](../../source/tables/adempiere.ad_column.md) |  |  |  |
| 18 | `EXP_EMBEDDEDFORMAT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.EXP_FORMAT.EXP_FORMAT_ID](../../source/tables/adempiere.exp_format.md) |  |  |  |
| 19 | `ISPARTUNIQUEINDEX` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 20 | `DATEFORMAT` | `VARCHAR2(40 CHAR)` | null |  |  |  |  |  |  |
| 21 | `EXP_FORMATLINE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_COLUMN](../../source/tables/adempiere.ad_column.md) | AD_COLUMN_ID → AD_COLUMN_ID | ADCOLUMN_EXPFORMATLINE |
| → references | [ADEMPIERE.EXP_FORMAT](../../source/tables/adempiere.exp_format.md) | EXP_EMBEDDEDFORMAT_ID → EXP_FORMAT_ID | EXPEMBEDDEDFORMAT_EXPFORMATLIN |
| → references | [ADEMPIERE.EXP_FORMAT](../../source/tables/adempiere.exp_format.md) | EXP_FORMAT_ID → EXP_FORMAT_ID | EXPFORMAT_EXPFORMATLINE |

```mermaid
erDiagram
  ADEMPIERE_EXP_FORMATLINE {
    NUMBER EXP_FORMATLINE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 VALUE
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    NUMBER EXP_FORMAT_ID FK
    NUMBER POSITION
    CHAR ISMANDATORY
    CHAR TYPE
    NUMBER AD_COLUMN_ID FK
    NUMBER EXP_EMBEDDEDFORMAT_ID FK
    CHAR ISPARTUNIQUEINDEX
    VARCHAR2 DATEFORMAT
    VARCHAR2 EXP_FORMATLINE_UU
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
  ADEMPIERE_EXP_FORMAT {
    NUMBER EXP_FORMAT_ID PK
    NUMBER AD_TABLE_ID FK
  }
  ADEMPIERE_EXP_FORMATLINE }o--o| ADEMPIERE_AD_COLUMN : "AD_COLUMN_ID"
  ADEMPIERE_EXP_FORMATLINE }o--o| ADEMPIERE_EXP_FORMAT : "EXP_EMBEDDEDFORMAT_ID"
  ADEMPIERE_EXP_FORMATLINE }o--o| ADEMPIERE_EXP_FORMAT : "EXP_FORMAT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.EXP_FORMATLINE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_app, deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__EXP_FORMATLINE](../../target/silver/tables/adempiere__exp_formatline.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `EXP_FORMATLINE_ID` | `ADEMPIERE__EXP_FORMATLINE.EXP_FORMATLINE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__EXP_FORMATLINE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__EXP_FORMATLINE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__EXP_FORMATLINE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__EXP_FORMATLINE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__EXP_FORMATLINE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__EXP_FORMATLINE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__EXP_FORMATLINE.UPDATEDBY` |  |  |
| `VALUE` | `ADEMPIERE__EXP_FORMATLINE.VALUE` |  |  |
| `NAME` | `ADEMPIERE__EXP_FORMATLINE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__EXP_FORMATLINE.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__EXP_FORMATLINE.HELP` |  |  |
| `EXP_FORMAT_ID` | `ADEMPIERE__EXP_FORMATLINE.EXP_FORMAT_ID` |  |  |
| `POSITION` | `ADEMPIERE__EXP_FORMATLINE.POSITION` |  |  |
| `ISMANDATORY` | `ADEMPIERE__EXP_FORMATLINE.ISMANDATORY` |  |  |
| `TYPE` | `ADEMPIERE__EXP_FORMATLINE.TYPE` |  |  |
| `AD_COLUMN_ID` | `ADEMPIERE__EXP_FORMATLINE.AD_COLUMN_ID` |  |  |
| `EXP_EMBEDDEDFORMAT_ID` | `ADEMPIERE__EXP_FORMATLINE.EXP_EMBEDDEDFORMAT_ID` |  |  |
| `ISPARTUNIQUEINDEX` | `ADEMPIERE__EXP_FORMATLINE.ISPARTUNIQUEINDEX` |  |  |
| `DATEFORMAT` | `ADEMPIERE__EXP_FORMATLINE.DATEFORMAT` |  |  |
| `EXP_FORMATLINE_UU` | `ADEMPIERE__EXP_FORMATLINE.EXP_FORMATLINE_UU` |  |  |
