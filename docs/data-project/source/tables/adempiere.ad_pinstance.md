---
title: "ADEMPIERE.AD_PINSTANCE"
order: 197
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.54e8b3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_PINSTANCE

Internal Process Table

<!-- ekos:manual id="source-adempiere.ad_pinstance" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_PINSTANCE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_PROCESS_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_PROCESS.AD_PROCESS_ID](../../source/tables/adempiere.ad_process.md) |  |  |  |
| 3 | `RECORD_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISPROCESSING` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `AD_USER_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `RESULT` | `NUMBER(10,0)` | null |  |  |  |  |  | 0 = Error, 1 = Success |
| 9 | `ERRORMSG` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  | Not just Error Messages |
| 10 | `AD_CLIENT_ID` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 11 | `AD_ORG_ID` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 12 | `CREATEDBY` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 13 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 14 | `ISACTIVE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 15 | `AD_PINSTANCE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 16 | `ISRUNASJOB` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 17 | `NOTIFICATIONTYPE` | `VARCHAR2(2 CHAR)` | null | yes |  |  |  |  |  |
| 18 | `NAME` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 19 | `REPORTTYPE` | `VARCHAR2(5 CHAR)` | null | yes |  |  |  |  |  |
| 20 | `AD_PRINTFORMAT_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_PRINTFORMAT.AD_PRINTFORMAT_ID](../../source/tables/adempiere.ad_printformat.md) |  |  |  |
| 21 | `ISSUMMARY` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 22 | `AD_LANGUAGE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE_ID](../../source/tables/adempiere.ad_language.md) |  |  |  |
| 23 | `AD_SESSION_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_SESSION.AD_SESSION_ID](../../source/tables/adempiere.ad_session.md) |  |  |  |
| 24 | `AD_TABLE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 25 | `RECORD_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 26 | `JSONDATA` | `CLOB` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE_ID → AD_LANGUAGE_ID | ADLANGUAGE_ADPINSTANCE |
| → references | [ADEMPIERE.AD_PRINTFORMAT](../../source/tables/adempiere.ad_printformat.md) | AD_PRINTFORMAT_ID → AD_PRINTFORMAT_ID | ADPRINTFORMAT_ADPINSTANCE |
| → references | [ADEMPIERE.AD_PROCESS](../../source/tables/adempiere.ad_process.md) | AD_PROCESS_ID → AD_PROCESS_ID | ADPROCESS_ADPINSTANCE |
| → references | [ADEMPIERE.AD_SESSION](../../source/tables/adempiere.ad_session.md) | AD_SESSION_ID → AD_SESSION_ID | ADSESSION_ADPINSTANCE |
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_ADPINSTANCE |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_PINSTANCE |
| ← referenced by | [ADEMPIERE.AD_PINSTANCE_PARA](../../source/tables/adempiere.ad_pinstance_para.md) | AD_PINSTANCE_ID → AD_PINSTANCE_ID | ADPINSTANCE_ADPINSTANCEPARA |
| ← referenced by | [ADEMPIERE.AD_VERIFYMIGRATION](../../source/tables/adempiere.ad_verifymigration.md) | AD_PINSTANCE_ID → AD_PINSTANCE_ID | ADPINSTANCE_ADVERIFYMIGRATION |
| ← referenced by | [ADEMPIERE.T_REPORT](../../source/tables/adempiere.t_report.md) | AD_PINSTANCE_ID → AD_PINSTANCE_ID | ADPINSTANCE_TREPORT |

```mermaid
erDiagram
  ADEMPIERE_AD_PINSTANCE {
    NUMBER AD_PINSTANCE_ID PK
    NUMBER AD_PROCESS_ID FK
    NUMBER RECORD_ID
    CHAR ISPROCESSING
    DATE CREATED
    NUMBER AD_USER_ID FK
    DATE UPDATED
    NUMBER RESULT "0 = Error, 1 = Success"
    VARCHAR2 ERRORMSG "Not just Error Messages"
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER CREATEDBY
    NUMBER UPDATEDBY
    CHAR ISACTIVE
    VARCHAR2 AD_PINSTANCE_UU
    CHAR ISRUNASJOB
    VARCHAR2 NOTIFICATIONTYPE
    VARCHAR2 NAME
    VARCHAR2 REPORTTYPE
    NUMBER AD_PRINTFORMAT_ID FK
    CHAR ISSUMMARY
    NUMBER AD_LANGUAGE_ID FK
    NUMBER AD_SESSION_ID FK
    NUMBER AD_TABLE_ID FK
    VARCHAR2 RECORD_UU
    CLOB JSONDATA
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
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
  ADEMPIERE_AD_PROCESS {
    NUMBER AD_PROCESS_ID PK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_REPORTVIEW_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER AD_FORM_ID FK
    NUMBER AD_CTXHELP_ID FK
  }
  ADEMPIERE_AD_SESSION {
    NUMBER AD_SESSION_ID PK
    NUMBER AD_ROLE_ID FK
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
  ADEMPIERE_AD_USER {
    NUMBER AD_USER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_GREETING_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_JOB_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER SALESREP_ID FK
    NUMBER BP_LOCATION_ID FK
    NUMBER R_DEFAULTMAILTEXT_ID FK
    NUMBER AD_IMAGE_ID FK
  }
  ADEMPIERE_AD_PINSTANCE_PARA {
    NUMBER AD_PINSTANCE_ID PK,FK
    NUMBER SEQNO PK
  }
  ADEMPIERE_AD_VERIFYMIGRATION {
    NUMBER AD_VERIFYMIGRATION_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
    NUMBER AD_PINSTANCE_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_COLUMN_ID FK
  }
  ADEMPIERE_T_REPORT {
    NUMBER AD_PINSTANCE_ID PK,FK
    NUMBER PA_REPORTLINE_ID PK,FK
    NUMBER RECORD_ID PK
    NUMBER FACT_ACCT_ID PK
  }
  ADEMPIERE_AD_PINSTANCE }o--o| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE_ID"
  ADEMPIERE_AD_PINSTANCE }o--o| ADEMPIERE_AD_PRINTFORMAT : "AD_PRINTFORMAT_ID"
  ADEMPIERE_AD_PINSTANCE }o--|| ADEMPIERE_AD_PROCESS : "AD_PROCESS_ID"
  ADEMPIERE_AD_PINSTANCE }o--o| ADEMPIERE_AD_SESSION : "AD_SESSION_ID"
  ADEMPIERE_AD_PINSTANCE }o--o| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_PINSTANCE }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_PRINTFORMAT }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_PRINTFORMAT }o--o| ADEMPIERE_AD_PROCESS : "JASPERPROCESS_ID"
  ADEMPIERE_AD_PROCESS }o--o| ADEMPIERE_AD_PRINTFORMAT : "AD_PRINTFORMAT_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_AD_PINSTANCE_PARA }o--|| ADEMPIERE_AD_PINSTANCE : "AD_PINSTANCE_ID"
  ADEMPIERE_AD_VERIFYMIGRATION }o--|| ADEMPIERE_AD_PINSTANCE : "AD_PINSTANCE_ID"
  ADEMPIERE_AD_VERIFYMIGRATION }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_VERIFYMIGRATION }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_VERIFYMIGRATION }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_T_REPORT }o--|| ADEMPIERE_AD_PINSTANCE : "AD_PINSTANCE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_PINSTANCE` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 0 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__AD_PINSTANCE](../../target/silver/tables/adempiere__ad_pinstance.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_PINSTANCE_ID` | `ADEMPIERE__AD_PINSTANCE.AD_PINSTANCE_ID` |  |  |
| `AD_PROCESS_ID` | `ADEMPIERE__AD_PINSTANCE.AD_PROCESS_ID` |  |  |
| `RECORD_ID` | `ADEMPIERE__AD_PINSTANCE.RECORD_ID` |  |  |
| `ISPROCESSING` | `ADEMPIERE__AD_PINSTANCE.ISPROCESSING` |  |  |
| `CREATED` | `ADEMPIERE__AD_PINSTANCE.CREATED` |  |  |
| `AD_USER_ID` | `ADEMPIERE__AD_PINSTANCE.AD_USER_ID` |  |  |
| `UPDATED` | `ADEMPIERE__AD_PINSTANCE.UPDATED` |  |  |
| `RESULT` | `ADEMPIERE__AD_PINSTANCE.RESULT` |  |  |
| `ERRORMSG` | `ADEMPIERE__AD_PINSTANCE.ERRORMSG` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_PINSTANCE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_PINSTANCE.AD_ORG_ID` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_PINSTANCE.CREATEDBY` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_PINSTANCE.UPDATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_PINSTANCE.ISACTIVE` |  |  |
| `AD_PINSTANCE_UU` | `ADEMPIERE__AD_PINSTANCE.AD_PINSTANCE_UU` |  |  |
| `ISRUNASJOB` | `ADEMPIERE__AD_PINSTANCE.ISRUNASJOB` |  |  |
| `NOTIFICATIONTYPE` | `ADEMPIERE__AD_PINSTANCE.NOTIFICATIONTYPE` |  |  |
| `NAME` | `ADEMPIERE__AD_PINSTANCE.NAME` |  |  |
| `REPORTTYPE` | `ADEMPIERE__AD_PINSTANCE.REPORTTYPE` |  |  |
| `AD_PRINTFORMAT_ID` | `ADEMPIERE__AD_PINSTANCE.AD_PRINTFORMAT_ID` |  |  |
| `ISSUMMARY` | `ADEMPIERE__AD_PINSTANCE.ISSUMMARY` |  |  |
| `AD_LANGUAGE_ID` | `ADEMPIERE__AD_PINSTANCE.AD_LANGUAGE_ID` |  |  |
| `AD_SESSION_ID` | `ADEMPIERE__AD_PINSTANCE.AD_SESSION_ID` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_PINSTANCE.AD_TABLE_ID` |  |  |
| `RECORD_UU` | `ADEMPIERE__AD_PINSTANCE.RECORD_UU` |  |  |
| `JSONDATA` | `ADEMPIERE__AD_PINSTANCE.JSONDATA` |  |  |
