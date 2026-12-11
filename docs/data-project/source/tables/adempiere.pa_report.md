---
title: "ADEMPIERE.PA_REPORT"
order: 846
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.58e8c5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PA_REPORT

<!-- ekos:manual id="source-adempiere.pa_report" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `PA_REPORT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `PA_REPORTLINESET_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.PA_REPORTLINESET.PA_REPORTLINESET_ID](../../source/tables/adempiere.pa_reportlineset.md) |  |  |  |
| 12 | `PA_REPORTCOLUMNSET_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.PA_REPORTCOLUMNSET.PA_REPORTCOLUMNSET_ID](../../source/tables/adempiere.pa_reportcolumnset.md) |  |  |  |
| 13 | `C_ACCTSCHEMA_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_ACCTSCHEMA.C_ACCTSCHEMA_ID](../../source/tables/adempiere.c_acctschema.md) |  |  |  |
| 14 | `C_CALENDAR_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_CALENDAR.C_CALENDAR_ID](../../source/tables/adempiere.c_calendar.md) |  |  |  |
| 15 | `PROCESSING` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 16 | `AD_PRINTFORMAT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_PRINTFORMAT.AD_PRINTFORMAT_ID](../../source/tables/adempiere.ad_printformat.md) |  |  |  |
| 17 | `LISTSOURCES` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 18 | `LISTTRX` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 19 | `JASPERPROCESS_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_PROCESS.AD_PROCESS_ID](../../source/tables/adempiere.ad_process.md) |  |  |  |
| 20 | `JASPERPROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 21 | `PA_REPORTCUBE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.PA_REPORTCUBE.PA_REPORTCUBE_ID](../../source/tables/adempiere.pa_reportcube.md) |  |  |  |
| 22 | `PA_REPORT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 23 | `LISTSOURCESXTRX` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 24 | `EXCLUDEADJUSTMENTPERIODS` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_PAREPORT |
| → references | [ADEMPIERE.AD_PRINTFORMAT](../../source/tables/adempiere.ad_printformat.md) | AD_PRINTFORMAT_ID → AD_PRINTFORMAT_ID | ADPRINTFORMAT_PAREPORT |
| → references | [ADEMPIERE.C_ACCTSCHEMA](../../source/tables/adempiere.c_acctschema.md) | C_ACCTSCHEMA_ID → C_ACCTSCHEMA_ID | CACCTSCHEMA_PAREPORT |
| → references | [ADEMPIERE.C_CALENDAR](../../source/tables/adempiere.c_calendar.md) | C_CALENDAR_ID → C_CALENDAR_ID | CCALENDAR_PAREPORT |
| → references | [ADEMPIERE.AD_PROCESS](../../source/tables/adempiere.ad_process.md) | JASPERPROCESS_ID → AD_PROCESS_ID | JASPERPROCESS_PAREPORT |
| → references | [ADEMPIERE.PA_REPORTCUBE](../../source/tables/adempiere.pa_reportcube.md) | PA_REPORTCUBE_ID → PA_REPORTCUBE_ID | PAREPORTCUBE_PAREPORT |
| → references | [ADEMPIERE.PA_REPORTCOLUMNSET](../../source/tables/adempiere.pa_reportcolumnset.md) | PA_REPORTCOLUMNSET_ID → PA_REPORTCOLUMNSET_ID | PAREPORT_COLUMNSET |
| → references | [ADEMPIERE.PA_REPORTLINESET](../../source/tables/adempiere.pa_reportlineset.md) | PA_REPORTLINESET_ID → PA_REPORTLINESET_ID | PAREPORT_LINESET |

```mermaid
erDiagram
  ADEMPIERE_PA_REPORT {
    NUMBER PA_REPORT_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID FK
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER PA_REPORTLINESET_ID FK
    NUMBER PA_REPORTCOLUMNSET_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER C_CALENDAR_ID FK
    CHAR PROCESSING
    NUMBER AD_PRINTFORMAT_ID FK
    CHAR LISTSOURCES
    CHAR LISTTRX
    NUMBER JASPERPROCESS_ID FK
    CHAR JASPERPROCESSING
    NUMBER PA_REPORTCUBE_ID FK
    VARCHAR2 PA_REPORT_UU
    CHAR LISTSOURCESXTRX
    CHAR EXCLUDEADJUSTMENTPERIODS
  }
  ADEMPIERE_AD_ORG {
    NUMBER AD_ORG_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
  }
  ADEMPIERE_AD_PRINTFORMAT {
    NUMBER AD_PRINTFORMAT_ID PK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_PRINTPAPER_ID FK
    NUMBER AD_PRINTCOLOR_ID FK
    NUMBER AD_PRINTFONT_ID FK
    NUMBER AD_REPORTVIEW_ID FK
    NUMBER AD_PRINTTABLEFORMAT_ID FK
    NUMBER JASPERPROCESS_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_PRINTHEADERFOOTER_ID FK
  }
  ADEMPIERE_C_ACCTSCHEMA {
    NUMBER C_ACCTSCHEMA_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_PERIOD_ID FK
    NUMBER M_COSTTYPE_ID FK
    NUMBER AD_ORGONLY_ID FK
  }
  ADEMPIERE_C_CALENDAR {
    NUMBER C_CALENDAR_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_AD_PROCESS {
    NUMBER AD_PROCESS_ID PK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_REPORTVIEW_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER AD_FORM_ID FK
    NUMBER AD_CTXHELP_ID FK
  }
  ADEMPIERE_PA_REPORTCUBE {
    NUMBER C_CALENDAR_ID FK
    NUMBER PA_REPORTCUBE_ID PK
  }
  ADEMPIERE_PA_REPORTCOLUMNSET {
    NUMBER PA_REPORTCOLUMNSET_ID PK
  }
  ADEMPIERE_PA_REPORTLINESET {
    NUMBER PA_REPORTLINESET_ID PK
  }
  ADEMPIERE_PA_REPORT }o--o| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_PA_REPORT }o--o| ADEMPIERE_AD_PRINTFORMAT : "AD_PRINTFORMAT_ID"
  ADEMPIERE_PA_REPORT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_PA_REPORT }o--|| ADEMPIERE_C_CALENDAR : "C_CALENDAR_ID"
  ADEMPIERE_PA_REPORT }o--o| ADEMPIERE_AD_PROCESS : "JASPERPROCESS_ID"
  ADEMPIERE_PA_REPORT }o--o| ADEMPIERE_PA_REPORTCUBE : "PA_REPORTCUBE_ID"
  ADEMPIERE_PA_REPORT }o--|| ADEMPIERE_PA_REPORTCOLUMNSET : "PA_REPORTCOLUMNSET_ID"
  ADEMPIERE_PA_REPORT }o--|| ADEMPIERE_PA_REPORTLINESET : "PA_REPORTLINESET_ID"
  ADEMPIERE_AD_PRINTFORMAT }o--o| ADEMPIERE_AD_PROCESS : "JASPERPROCESS_ID"
  ADEMPIERE_C_ACCTSCHEMA }o--o| ADEMPIERE_AD_ORG : "AD_ORGONLY_ID"
  ADEMPIERE_C_ACCTSCHEMA }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_CALENDAR }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_PROCESS }o--o| ADEMPIERE_AD_PRINTFORMAT : "AD_PRINTFORMAT_ID"
  ADEMPIERE_PA_REPORTCUBE }o--|| ADEMPIERE_C_CALENDAR : "C_CALENDAR_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PA_REPORT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PA_REPORT](../../target/silver/tables/adempiere__pa_report.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `PA_REPORT_ID` | `ADEMPIERE__PA_REPORT.PA_REPORT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__PA_REPORT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PA_REPORT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__PA_REPORT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__PA_REPORT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PA_REPORT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__PA_REPORT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PA_REPORT.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__PA_REPORT.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__PA_REPORT.DESCRIPTION` |  |  |
| `PA_REPORTLINESET_ID` | `ADEMPIERE__PA_REPORT.PA_REPORTLINESET_ID` |  |  |
| `PA_REPORTCOLUMNSET_ID` | `ADEMPIERE__PA_REPORT.PA_REPORTCOLUMNSET_ID` |  |  |
| `C_ACCTSCHEMA_ID` | `ADEMPIERE__PA_REPORT.C_ACCTSCHEMA_ID` |  |  |
| `C_CALENDAR_ID` | `ADEMPIERE__PA_REPORT.C_CALENDAR_ID` |  |  |
| `PROCESSING` | `ADEMPIERE__PA_REPORT.PROCESSING` |  |  |
| `AD_PRINTFORMAT_ID` | `ADEMPIERE__PA_REPORT.AD_PRINTFORMAT_ID` |  |  |
| `LISTSOURCES` | `ADEMPIERE__PA_REPORT.LISTSOURCES` |  |  |
| `LISTTRX` | `ADEMPIERE__PA_REPORT.LISTTRX` |  |  |
| `JASPERPROCESS_ID` | `ADEMPIERE__PA_REPORT.JASPERPROCESS_ID` |  |  |
| `JASPERPROCESSING` | `ADEMPIERE__PA_REPORT.JASPERPROCESSING` |  |  |
| `PA_REPORTCUBE_ID` | `ADEMPIERE__PA_REPORT.PA_REPORTCUBE_ID` |  |  |
| `PA_REPORT_UU` | `ADEMPIERE__PA_REPORT.PA_REPORT_UU` |  |  |
| `LISTSOURCESXTRX` | `ADEMPIERE__PA_REPORT.LISTSOURCESXTRX` |  |  |
| `EXCLUDEADJUSTMENTPERIODS` | `ADEMPIERE__PA_REPORT.EXCLUDEADJUSTMENTPERIODS` |  |  |
