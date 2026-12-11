---
title: "ADEMPIERE.AD_PRINTLABELLINE"
order: 212
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.9711a6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_PRINTLABELLINE

<!-- ekos:manual id="source-adempiere.ad_printlabelline" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_PRINTLABELLINE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `AD_PRINTLABEL_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_PRINTLABEL.AD_PRINTLABEL_ID](../../source/tables/adempiere.ad_printlabel.md) |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `SEQNO` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `LABELFORMATTYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 13 | `PRINTNAME` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 14 | `AD_COLUMN_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_COLUMN.AD_COLUMN_ID](../../source/tables/adempiere.ad_column.md) |  |  |  |
| 15 | `AD_LABELPRINTERFUNCTION_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_LABELPRINTERFUNCTION.AD_LABELPRINTERFUNCTION_ID](../../source/tables/adempiere.ad_labelprinterfunction.md) |  |  |  |
| 16 | `XPOSITION` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 17 | `YPOSITION` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 18 | `AD_PRINTLABELLINE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_COLUMN](../../source/tables/adempiere.ad_column.md) | AD_COLUMN_ID → AD_COLUMN_ID | ADCOLUMN_ADPRINTLABELLINE |
| → references | [ADEMPIERE.AD_LABELPRINTERFUNCTION](../../source/tables/adempiere.ad_labelprinterfunction.md) | AD_LABELPRINTERFUNCTION_ID → AD_LABELPRINTERFUNCTION_ID | ADLABELPRINTFUNC_LABELLINE |
| → references | [ADEMPIERE.AD_PRINTLABEL](../../source/tables/adempiere.ad_printlabel.md) | AD_PRINTLABEL_ID → AD_PRINTLABEL_ID | ADPRINTLABEL_ADPRINTLABELLINE |
| ← referenced by | [ADEMPIERE.AD_PRINTLABELLINE_TRL](../../source/tables/adempiere.ad_printlabelline_trl.md) | AD_PRINTLABELLINE_ID → AD_PRINTLABELLINE_ID | ADPRINTLABELLINE_TRL |

```mermaid
erDiagram
  ADEMPIERE_AD_PRINTLABELLINE {
    NUMBER AD_PRINTLABELLINE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_PRINTLABEL_ID FK
    VARCHAR2 NAME
    NUMBER SEQNO
    CHAR LABELFORMATTYPE
    VARCHAR2 PRINTNAME
    NUMBER AD_COLUMN_ID FK
    NUMBER AD_LABELPRINTERFUNCTION_ID FK
    NUMBER XPOSITION
    NUMBER YPOSITION
    VARCHAR2 AD_PRINTLABELLINE_UU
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
  ADEMPIERE_AD_LABELPRINTERFUNCTION {
    NUMBER AD_LABELPRINTERFUNCTION_ID PK
    NUMBER AD_LABELPRINTER_ID FK
  }
  ADEMPIERE_AD_PRINTLABEL {
    NUMBER AD_PRINTLABEL_ID PK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_LABELPRINTER_ID FK
  }
  ADEMPIERE_AD_PRINTLABELLINE_TRL {
    NUMBER AD_PRINTLABELLINE_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
  }
  ADEMPIERE_AD_PRINTLABELLINE }o--o| ADEMPIERE_AD_COLUMN : "AD_COLUMN_ID"
  ADEMPIERE_AD_PRINTLABELLINE }o--|| ADEMPIERE_AD_LABELPRINTERFUNCTION : "AD_LABELPRINTERFUNCTION_ID"
  ADEMPIERE_AD_PRINTLABELLINE }o--|| ADEMPIERE_AD_PRINTLABEL : "AD_PRINTLABEL_ID"
  ADEMPIERE_AD_PRINTLABELLINE_TRL }o--|| ADEMPIERE_AD_PRINTLABELLINE : "AD_PRINTLABELLINE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_PRINTLABELLINE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_PRINTLABELLINE](../../target/silver/tables/adempiere__ad_printlabelline.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_PRINTLABELLINE_ID` | `ADEMPIERE__AD_PRINTLABELLINE.AD_PRINTLABELLINE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_PRINTLABELLINE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_PRINTLABELLINE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_PRINTLABELLINE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_PRINTLABELLINE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_PRINTLABELLINE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_PRINTLABELLINE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_PRINTLABELLINE.UPDATEDBY` |  |  |
| `AD_PRINTLABEL_ID` | `ADEMPIERE__AD_PRINTLABELLINE.AD_PRINTLABEL_ID` |  |  |
| `NAME` | `ADEMPIERE__AD_PRINTLABELLINE.NAME` |  |  |
| `SEQNO` | `ADEMPIERE__AD_PRINTLABELLINE.SEQNO` |  |  |
| `LABELFORMATTYPE` | `ADEMPIERE__AD_PRINTLABELLINE.LABELFORMATTYPE` |  |  |
| `PRINTNAME` | `ADEMPIERE__AD_PRINTLABELLINE.PRINTNAME` |  |  |
| `AD_COLUMN_ID` | `ADEMPIERE__AD_PRINTLABELLINE.AD_COLUMN_ID` |  |  |
| `AD_LABELPRINTERFUNCTION_ID` | `ADEMPIERE__AD_PRINTLABELLINE.AD_LABELPRINTERFUNCTION_ID` |  |  |
| `XPOSITION` | `ADEMPIERE__AD_PRINTLABELLINE.XPOSITION` |  |  |
| `YPOSITION` | `ADEMPIERE__AD_PRINTLABELLINE.YPOSITION` |  |  |
| `AD_PRINTLABELLINE_UU` | `ADEMPIERE__AD_PRINTLABELLINE.AD_PRINTLABELLINE_UU` |  |  |
