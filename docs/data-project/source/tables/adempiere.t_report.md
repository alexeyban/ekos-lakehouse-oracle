---
title: "ADEMPIERE.T_REPORT"
order: 925
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.fdd434
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.T_REPORT

Temporary Store for Report Data

<!-- ekos:manual id="source-adempiere.t_report" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_PINSTANCE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_PINSTANCE.AD_PINSTANCE_ID](../../source/tables/adempiere.ad_pinstance.md) |  |  |  |
| 2 | `PA_REPORTLINE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.PA_REPORTLINE.PA_REPORTLINE_ID](../../source/tables/adempiere.pa_reportline.md) |  |  |  |
| 3 | `RECORD_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 4 | `FACT_ACCT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 5 | `SEQNO` | `NUMBER` | null |  |  |  |  |  |  |
| 6 | `LEVELNO` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 7 | `NAME` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 8 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 9 | `COL_0` | `NUMBER` | null |  |  |  |  |  |  |
| 10 | `COL_2` | `NUMBER` | null |  |  |  |  |  |  |
| 11 | `COL_1` | `NUMBER` | null |  |  |  |  |  |  |
| 12 | `COL_3` | `NUMBER` | null |  |  |  |  |  |  |
| 13 | `COL_4` | `NUMBER` | null |  |  |  |  |  |  |
| 14 | `COL_5` | `NUMBER` | null |  |  |  |  |  |  |
| 15 | `COL_6` | `NUMBER` | null |  |  |  |  |  |  |
| 16 | `COL_7` | `NUMBER` | null |  |  |  |  |  |  |
| 17 | `COL_8` | `NUMBER` | null |  |  |  |  |  |  |
| 18 | `COL_9` | `NUMBER` | null |  |  |  |  |  |  |
| 19 | `COL_10` | `NUMBER` | null |  |  |  |  |  |  |
| 20 | `COL_11` | `NUMBER` | null |  |  |  |  |  |  |
| 21 | `COL_12` | `NUMBER` | null |  |  |  |  |  |  |
| 22 | `COL_13` | `NUMBER` | null |  |  |  |  |  |  |
| 23 | `COL_14` | `NUMBER` | null |  |  |  |  |  |  |
| 24 | `COL_15` | `NUMBER` | null |  |  |  |  |  |  |
| 25 | `COL_16` | `NUMBER` | null |  |  |  |  |  |  |
| 26 | `COL_17` | `NUMBER` | null |  |  |  |  |  |  |
| 27 | `COL_18` | `NUMBER` | null |  |  |  |  |  |  |
| 28 | `COL_19` | `NUMBER` | null |  |  |  |  |  |  |
| 29 | `COL_20` | `NUMBER` | null |  |  |  |  |  |  |
| 30 | `T_REPORT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 31 | `COL_21` | `NUMBER` | null | yes |  |  |  |  |  |
| 32 | `COL_22` | `NUMBER` | null | yes |  |  |  |  |  |
| 33 | `COL_23` | `NUMBER` | null | yes |  |  |  |  |  |
| 34 | `COL_24` | `NUMBER` | null | yes |  |  |  |  |  |
| 35 | `COL_25` | `NUMBER` | null | yes |  |  |  |  |  |
| 36 | `COL_26` | `NUMBER` | null | yes |  |  |  |  |  |
| 37 | `COL_27` | `NUMBER` | null | yes |  |  |  |  |  |
| 38 | `COL_28` | `NUMBER` | null | yes |  |  |  |  |  |
| 39 | `COL_29` | `NUMBER` | null | yes |  |  |  |  |  |
| 40 | `COL_30` | `NUMBER` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_PINSTANCE](../../source/tables/adempiere.ad_pinstance.md) | AD_PINSTANCE_ID → AD_PINSTANCE_ID | ADPINSTANCE_TREPORT |
| → references | [ADEMPIERE.PA_REPORTLINE](../../source/tables/adempiere.pa_reportline.md) | PA_REPORTLINE_ID → PA_REPORTLINE_ID | PAREPORTLINE_TREPORT |

```mermaid
erDiagram
  ADEMPIERE_T_REPORT {
    NUMBER AD_PINSTANCE_ID PK,FK
    NUMBER PA_REPORTLINE_ID PK,FK
    NUMBER RECORD_ID PK
    NUMBER FACT_ACCT_ID PK
    NUMBER SEQNO
    NUMBER LEVELNO
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER COL_0
    NUMBER COL_2
    NUMBER COL_1
    NUMBER COL_3
    NUMBER COL_4
    NUMBER COL_5
    NUMBER COL_6
    NUMBER COL_7
    NUMBER COL_8
    NUMBER COL_9
    NUMBER COL_10
    NUMBER COL_11
    NUMBER COL_12
    NUMBER COL_13
    NUMBER COL_14
    NUMBER COL_15
    NUMBER COL_16
    NUMBER COL_17
    NUMBER COL_18
    NUMBER COL_19
    NUMBER COL_20
    VARCHAR2 T_REPORT_UU
    NUMBER COL_21
    NUMBER COL_22
    NUMBER COL_23
    NUMBER COL_24
    NUMBER COL_25
    NUMBER COL_26
    NUMBER COL_27
    NUMBER COL_28
    NUMBER COL_29
    NUMBER COL_30
  }
  ADEMPIERE_AD_PINSTANCE {
    NUMBER AD_PINSTANCE_ID PK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER AD_LANGUAGE_ID FK
    NUMBER AD_SESSION_ID FK
    NUMBER AD_TABLE_ID FK
  }
  ADEMPIERE_PA_REPORTLINE {
    NUMBER PA_REPORTLINE_ID PK
    NUMBER PA_REPORTLINESET_ID FK
    NUMBER PARENT_ID FK
    NUMBER OPER_1_ID FK
    NUMBER OPER_2_ID FK
    NUMBER GL_BUDGET_ID FK
  }
  ADEMPIERE_T_REPORT }o--|| ADEMPIERE_AD_PINSTANCE : "AD_PINSTANCE_ID"
  ADEMPIERE_T_REPORT }o--|| ADEMPIERE_PA_REPORTLINE : "PA_REPORTLINE_ID"
  ADEMPIERE_PA_REPORTLINE }o--o| ADEMPIERE_PA_REPORTLINE : "OPER_1_ID"
  ADEMPIERE_PA_REPORTLINE }o--o| ADEMPIERE_PA_REPORTLINE : "OPER_2_ID"
  ADEMPIERE_PA_REPORTLINE }o--o| ADEMPIERE_PA_REPORTLINE : "PARENT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.T_REPORT` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 0 rows |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__T_REPORT](../../target/silver/tables/adempiere__t_report.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_PINSTANCE_ID` | `ADEMPIERE__T_REPORT.AD_PINSTANCE_ID` |  |  |
| `PA_REPORTLINE_ID` | `ADEMPIERE__T_REPORT.PA_REPORTLINE_ID` |  |  |
| `RECORD_ID` | `ADEMPIERE__T_REPORT.RECORD_ID` |  |  |
| `FACT_ACCT_ID` | `ADEMPIERE__T_REPORT.FACT_ACCT_ID` |  |  |
| `SEQNO` | `ADEMPIERE__T_REPORT.SEQNO` |  |  |
| `LEVELNO` | `ADEMPIERE__T_REPORT.LEVELNO` |  |  |
| `NAME` | `ADEMPIERE__T_REPORT.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__T_REPORT.DESCRIPTION` |  |  |
| `COL_0` | `ADEMPIERE__T_REPORT.COL_0` |  |  |
| `COL_2` | `ADEMPIERE__T_REPORT.COL_2` |  |  |
| `COL_1` | `ADEMPIERE__T_REPORT.COL_1` |  |  |
| `COL_3` | `ADEMPIERE__T_REPORT.COL_3` |  |  |
| `COL_4` | `ADEMPIERE__T_REPORT.COL_4` |  |  |
| `COL_5` | `ADEMPIERE__T_REPORT.COL_5` |  |  |
| `COL_6` | `ADEMPIERE__T_REPORT.COL_6` |  |  |
| `COL_7` | `ADEMPIERE__T_REPORT.COL_7` |  |  |
| `COL_8` | `ADEMPIERE__T_REPORT.COL_8` |  |  |
| `COL_9` | `ADEMPIERE__T_REPORT.COL_9` |  |  |
| `COL_10` | `ADEMPIERE__T_REPORT.COL_10` |  |  |
| `COL_11` | `ADEMPIERE__T_REPORT.COL_11` |  |  |
| `COL_12` | `ADEMPIERE__T_REPORT.COL_12` |  |  |
| `COL_13` | `ADEMPIERE__T_REPORT.COL_13` |  |  |
| `COL_14` | `ADEMPIERE__T_REPORT.COL_14` |  |  |
| `COL_15` | `ADEMPIERE__T_REPORT.COL_15` |  |  |
| `COL_16` | `ADEMPIERE__T_REPORT.COL_16` |  |  |
| `COL_17` | `ADEMPIERE__T_REPORT.COL_17` |  |  |
| `COL_18` | `ADEMPIERE__T_REPORT.COL_18` |  |  |
| `COL_19` | `ADEMPIERE__T_REPORT.COL_19` |  |  |
| `COL_20` | `ADEMPIERE__T_REPORT.COL_20` |  |  |
| `T_REPORT_UU` | `ADEMPIERE__T_REPORT.T_REPORT_UU` |  |  |
| `COL_21` | `ADEMPIERE__T_REPORT.COL_21` |  |  |
| `COL_22` | `ADEMPIERE__T_REPORT.COL_22` |  |  |
| `COL_23` | `ADEMPIERE__T_REPORT.COL_23` |  |  |
| `COL_24` | `ADEMPIERE__T_REPORT.COL_24` |  |  |
| `COL_25` | `ADEMPIERE__T_REPORT.COL_25` |  |  |
| `COL_26` | `ADEMPIERE__T_REPORT.COL_26` |  |  |
| `COL_27` | `ADEMPIERE__T_REPORT.COL_27` |  |  |
| `COL_28` | `ADEMPIERE__T_REPORT.COL_28` |  |  |
| `COL_29` | `ADEMPIERE__T_REPORT.COL_29` |  |  |
| `COL_30` | `ADEMPIERE__T_REPORT.COL_30` |  |  |
