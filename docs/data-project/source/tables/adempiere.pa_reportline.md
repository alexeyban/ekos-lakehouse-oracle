---
title: "ADEMPIERE.PA_REPORTLINE"
order: 851
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.d55a82
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PA_REPORTLINE

<!-- ekos:manual id="source-adempiere.pa_reportline" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `PA_REPORTLINE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `PA_REPORTLINESET_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.PA_REPORTLINESET.PA_REPORTLINESET_ID](../../source/tables/adempiere.pa_reportlineset.md) |  |  |  |
| 10 | `NAME` | `VARCHAR2(255 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `SEQNO` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 13 | `ISPRINTED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `PARENT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.PA_REPORTLINE.PA_REPORTLINE_ID](../../source/tables/adempiere.pa_reportline.md) |  |  |  |
| 15 | `ISSUMMARY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `LINETYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  | (C)alculation (S)egmentValue |
| 17 | `CALCULATIONTYPE` | `CHAR(1)` | null |  |  |  |  |  |  |
| 18 | `OPER_1_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.PA_REPORTLINE.PA_REPORTLINE_ID](../../source/tables/adempiere.pa_reportline.md) |  |  |  |
| 19 | `OPER_2_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.PA_REPORTLINE.PA_REPORTLINE_ID](../../source/tables/adempiere.pa_reportline.md) |  |  |  |
| 20 | `POSTINGTYPE` | `CHAR(1)` | null |  |  |  |  |  |  |
| 21 | `GL_BUDGET_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.GL_BUDGET.GL_BUDGET_ID](../../source/tables/adempiere.gl_budget.md) |  |  |  |
| 22 | `AMOUNTTYPE` | `CHAR(2)` | null |  |  |  |  |  |  |
| 23 | `PAAMOUNTTYPE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 24 | `PAPERIODTYPE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 25 | `PA_REPORTLINE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 26 | `ISINVERSEDEBITCREDITONLY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 27 | `ISSHOWOPPOSITESIGN` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 28 | `OVERLINESTROKETYPE` | `VARCHAR2(3 CHAR)` | null | yes |  |  |  |  |  |
| 29 | `UNDERLINESTROKETYPE` | `VARCHAR2(3 CHAR)` | null | yes |  |  |  |  |  |
| 30 | `ROUNDFACTOR` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 31 | `MULTIPLIER` | `NUMBER` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.GL_BUDGET](../../source/tables/adempiere.gl_budget.md) | GL_BUDGET_ID → GL_BUDGET_ID | GLBUDGET_PAREPORTLINE |
| → references | [ADEMPIERE.PA_REPORTLINESET](../../source/tables/adempiere.pa_reportlineset.md) | PA_REPORTLINESET_ID → PA_REPORTLINESET_ID | PAREPORTLINESET_LINE |
| → references | [ADEMPIERE.PA_REPORTLINE](../../source/tables/adempiere.pa_reportline.md) | OPER_1_ID → PA_REPORTLINE_ID | PAREPORTLINE_OPER1 |
| → references | [ADEMPIERE.PA_REPORTLINE](../../source/tables/adempiere.pa_reportline.md) | OPER_2_ID → PA_REPORTLINE_ID | PAREPORTLINE_OPER2 |
| → references | [ADEMPIERE.PA_REPORTLINE](../../source/tables/adempiere.pa_reportline.md) | PARENT_ID → PA_REPORTLINE_ID | PAREPORTLINE_PARENT |
| ← referenced by | [ADEMPIERE.PA_REPORTLINE](../../source/tables/adempiere.pa_reportline.md) | OPER_1_ID → PA_REPORTLINE_ID | PAREPORTLINE_OPER1 |
| ← referenced by | [ADEMPIERE.PA_REPORTLINE](../../source/tables/adempiere.pa_reportline.md) | OPER_2_ID → PA_REPORTLINE_ID | PAREPORTLINE_OPER2 |
| ← referenced by | [ADEMPIERE.PA_REPORTLINE](../../source/tables/adempiere.pa_reportline.md) | PARENT_ID → PA_REPORTLINE_ID | PAREPORTLINE_PARENT |
| ← referenced by | [ADEMPIERE.PA_REPORTLINE_TRL](../../source/tables/adempiere.pa_reportline_trl.md) | PA_REPORTLINE_ID → PA_REPORTLINE_ID | PAREPORTLINE_PAREPORTLINETRL |
| ← referenced by | [ADEMPIERE.PA_REPORTSOURCE](../../source/tables/adempiere.pa_reportsource.md) | PA_REPORTLINE_ID → PA_REPORTLINE_ID | PAREPORTLINE_PAREPORTSOURCE |
| ← referenced by | [ADEMPIERE.T_REPORT](../../source/tables/adempiere.t_report.md) | PA_REPORTLINE_ID → PA_REPORTLINE_ID | PAREPORTLINE_TREPORT |

```mermaid
erDiagram
  ADEMPIERE_PA_REPORTLINE {
    NUMBER PA_REPORTLINE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER PA_REPORTLINESET_ID FK
    VARCHAR2 NAME
    NUMBER SEQNO
    VARCHAR2 DESCRIPTION
    CHAR ISPRINTED
    NUMBER PARENT_ID FK
    CHAR ISSUMMARY
    CHAR LINETYPE "(C)alculation (S)egmentValue"
    CHAR CALCULATIONTYPE
    NUMBER OPER_1_ID FK
    NUMBER OPER_2_ID FK
    CHAR POSTINGTYPE
    NUMBER GL_BUDGET_ID FK
    CHAR AMOUNTTYPE
    CHAR PAAMOUNTTYPE
    CHAR PAPERIODTYPE
    VARCHAR2 PA_REPORTLINE_UU
    CHAR ISINVERSEDEBITCREDITONLY
    CHAR ISSHOWOPPOSITESIGN
    VARCHAR2 OVERLINESTROKETYPE
    VARCHAR2 UNDERLINESTROKETYPE
    NUMBER ROUNDFACTOR
    NUMBER MULTIPLIER
  }
  ADEMPIERE_GL_BUDGET {
    NUMBER GL_BUDGET_ID PK
  }
  ADEMPIERE_PA_REPORTLINESET {
    NUMBER PA_REPORTLINESET_ID PK
  }
  ADEMPIERE_PA_REPORTLINE_TRL {
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER PA_REPORTLINE_ID PK,FK
  }
  ADEMPIERE_PA_REPORTSOURCE {
    NUMBER PA_REPORTSOURCE_ID PK
    NUMBER PA_REPORTLINE_ID FK
    NUMBER ORG_ID FK
    NUMBER C_ELEMENTVALUE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER AD_ORGTRX_ID FK
  }
  ADEMPIERE_T_REPORT {
    NUMBER AD_PINSTANCE_ID PK,FK
    NUMBER PA_REPORTLINE_ID PK,FK
    NUMBER RECORD_ID PK
    NUMBER FACT_ACCT_ID PK
  }
  ADEMPIERE_PA_REPORTLINE }o--o| ADEMPIERE_GL_BUDGET : "GL_BUDGET_ID"
  ADEMPIERE_PA_REPORTLINE }o--|| ADEMPIERE_PA_REPORTLINESET : "PA_REPORTLINESET_ID"
  ADEMPIERE_PA_REPORTLINE }o--o| ADEMPIERE_PA_REPORTLINE : "OPER_1_ID"
  ADEMPIERE_PA_REPORTLINE }o--o| ADEMPIERE_PA_REPORTLINE : "OPER_2_ID"
  ADEMPIERE_PA_REPORTLINE }o--o| ADEMPIERE_PA_REPORTLINE : "PARENT_ID"
  ADEMPIERE_PA_REPORTLINE_TRL }o--|| ADEMPIERE_PA_REPORTLINE : "PA_REPORTLINE_ID"
  ADEMPIERE_PA_REPORTSOURCE }o--|| ADEMPIERE_PA_REPORTLINE : "PA_REPORTLINE_ID"
  ADEMPIERE_T_REPORT }o--|| ADEMPIERE_PA_REPORTLINE : "PA_REPORTLINE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PA_REPORTLINE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class raw_sql_sets_updated: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PA_REPORTLINE](../../target/silver/tables/adempiere__pa_reportline.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `PA_REPORTLINE_ID` | `ADEMPIERE__PA_REPORTLINE.PA_REPORTLINE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__PA_REPORTLINE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PA_REPORTLINE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__PA_REPORTLINE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__PA_REPORTLINE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PA_REPORTLINE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__PA_REPORTLINE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PA_REPORTLINE.UPDATEDBY` |  |  |
| `PA_REPORTLINESET_ID` | `ADEMPIERE__PA_REPORTLINE.PA_REPORTLINESET_ID` |  |  |
| `NAME` | `ADEMPIERE__PA_REPORTLINE.NAME` |  |  |
| `SEQNO` | `ADEMPIERE__PA_REPORTLINE.SEQNO` |  |  |
| `DESCRIPTION` | `ADEMPIERE__PA_REPORTLINE.DESCRIPTION` |  |  |
| `ISPRINTED` | `ADEMPIERE__PA_REPORTLINE.ISPRINTED` |  |  |
| `PARENT_ID` | `ADEMPIERE__PA_REPORTLINE.PARENT_ID` |  |  |
| `ISSUMMARY` | `ADEMPIERE__PA_REPORTLINE.ISSUMMARY` |  |  |
| `LINETYPE` | `ADEMPIERE__PA_REPORTLINE.LINETYPE` |  |  |
| `CALCULATIONTYPE` | `ADEMPIERE__PA_REPORTLINE.CALCULATIONTYPE` |  |  |
| `OPER_1_ID` | `ADEMPIERE__PA_REPORTLINE.OPER_1_ID` |  |  |
| `OPER_2_ID` | `ADEMPIERE__PA_REPORTLINE.OPER_2_ID` |  |  |
| `POSTINGTYPE` | `ADEMPIERE__PA_REPORTLINE.POSTINGTYPE` |  |  |
| `GL_BUDGET_ID` | `ADEMPIERE__PA_REPORTLINE.GL_BUDGET_ID` |  |  |
| `AMOUNTTYPE` | `ADEMPIERE__PA_REPORTLINE.AMOUNTTYPE` |  |  |
| `PAAMOUNTTYPE` | `ADEMPIERE__PA_REPORTLINE.PAAMOUNTTYPE` |  |  |
| `PAPERIODTYPE` | `ADEMPIERE__PA_REPORTLINE.PAPERIODTYPE` |  |  |
| `PA_REPORTLINE_UU` | `ADEMPIERE__PA_REPORTLINE.PA_REPORTLINE_UU` |  |  |
| `ISINVERSEDEBITCREDITONLY` | `ADEMPIERE__PA_REPORTLINE.ISINVERSEDEBITCREDITONLY` |  |  |
| `ISSHOWOPPOSITESIGN` | `ADEMPIERE__PA_REPORTLINE.ISSHOWOPPOSITESIGN` |  |  |
| `OVERLINESTROKETYPE` | `ADEMPIERE__PA_REPORTLINE.OVERLINESTROKETYPE` |  |  |
| `UNDERLINESTROKETYPE` | `ADEMPIERE__PA_REPORTLINE.UNDERLINESTROKETYPE` |  |  |
| `ROUNDFACTOR` | `ADEMPIERE__PA_REPORTLINE.ROUNDFACTOR` |  |  |
| `MULTIPLIER` | `ADEMPIERE__PA_REPORTLINE.MULTIPLIER` |  |  |
