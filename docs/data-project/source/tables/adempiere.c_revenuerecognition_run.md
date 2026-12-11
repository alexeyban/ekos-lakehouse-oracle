---
title: "ADEMPIERE.C_REVENUERECOGNITION_RUN"
order: 595
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.653dc0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_REVENUERECOGNITION_RUN

<!-- ekos:manual id="source-adempiere.c_revenuerecognition_run" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_REVENUERECOGNITION_RUN_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `C_REVENUERECOGNITION_PLAN_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_REVENUERECOGNITION_PLAN.C_REVENUERECOGNITION_PLAN_ID](../../source/tables/adempiere.c_revenuerecognition_plan.md) |  |  |  |
| 10 | `GL_JOURNAL_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.GL_JOURNAL.GL_JOURNAL_ID](../../source/tables/adempiere.gl_journal.md) |  |  |  |
| 11 | `RECOGNIZEDAMT` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 12 | `C_REVENUERECOGNITION_RUN_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 13 | `DATERECOGNIZED` | `DATE` | null | yes |  |  |  |  |  |
| 14 | `C_REVENUERECOG_SERVICE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.C_REVENUERECOG_SERVICE.C_REVENUERECOG_SERVICE_ID](../../source/tables/adempiere.c_revenuerecog_service.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_REVENUERECOG_SERVICE](../../source/tables/adempiere.c_revenuerecog_service.md) | C_REVENUERECOG_SERVICE_ID → C_REVENUERECOG_SERVICE_ID | CREVENUERECOGSERVICE_CREVENUER |
| → references | [ADEMPIERE.C_REVENUERECOGNITION_PLAN](../../source/tables/adempiere.c_revenuerecognition_plan.md) | C_REVENUERECOGNITION_PLAN_ID → C_REVENUERECOGNITION_PLAN_ID | CREVRECPLAN_CREFRECRUN |
| → references | [ADEMPIERE.GL_JOURNAL](../../source/tables/adempiere.gl_journal.md) | GL_JOURNAL_ID → GL_JOURNAL_ID | GLJOURNAL_CREVENUERECRUN |

```mermaid
erDiagram
  ADEMPIERE_C_REVENUERECOGNITION_RUN {
    NUMBER C_REVENUERECOGNITION_RUN_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER C_REVENUERECOGNITION_PLAN_ID FK
    NUMBER GL_JOURNAL_ID FK
    NUMBER RECOGNIZEDAMT
    VARCHAR2 C_REVENUERECOGNITION_RUN_UU
    DATE DATERECOGNIZED
    NUMBER C_REVENUERECOG_SERVICE_ID FK
  }
  ADEMPIERE_C_REVENUERECOG_SERVICE {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER C_REVENUERECOGNITION_ID FK
    NUMBER C_REVENUERECOG_SERVICE_ID PK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_C_REVENUERECOGNITION_PLAN {
    NUMBER C_REVENUERECOGNITION_PLAN_ID PK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER C_REVENUERECOGNITION_ID FK
    NUMBER C_INVOICELINE_ID FK
    NUMBER UNEARNEDREVENUE_ACCT FK
    NUMBER P_REVENUE_ACCT FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_GL_JOURNAL {
    NUMBER GL_JOURNAL_ID PK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER GL_BUDGET_ID FK
    NUMBER GL_CATEGORY_ID FK
    NUMBER C_PERIOD_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER GL_JOURNALBATCH_ID FK
    NUMBER C_CONVERSIONTYPE_ID FK
    NUMBER REVERSAL_ID FK
  }
  ADEMPIERE_C_REVENUERECOGNITION_RUN }o--o| ADEMPIERE_C_REVENUERECOG_SERVICE : "C_REVENUERECOG_SERVICE_ID"
  ADEMPIERE_C_REVENUERECOGNITION_RUN }o--|| ADEMPIERE_C_REVENUERECOGNITION_PLAN : "C_REVENUERECOGNITION_PLAN_ID"
  ADEMPIERE_C_REVENUERECOGNITION_RUN }o--o| ADEMPIERE_GL_JOURNAL : "GL_JOURNAL_ID"
  ADEMPIERE_GL_JOURNAL }o--o| ADEMPIERE_GL_JOURNAL : "REVERSAL_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_REVENUERECOGNITION_RUN` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_REVENUERECOGNITION_RUN](../../target/silver/tables/adempiere__c_revenuerecognition_run.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_REVENUERECOGNITION_RUN_ID` | `ADEMPIERE__C_REVENUERECOGNITION_RUN.C_REVENUERECOGNITION_RUN_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_REVENUERECOGNITION_RUN.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_REVENUERECOGNITION_RUN.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_REVENUERECOGNITION_RUN.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_REVENUERECOGNITION_RUN.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_REVENUERECOGNITION_RUN.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_REVENUERECOGNITION_RUN.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_REVENUERECOGNITION_RUN.UPDATEDBY` |  |  |
| `C_REVENUERECOGNITION_PLAN_ID` | `ADEMPIERE__C_REVENUERECOGNITION_RUN.C_REVENUERECOGNITION_PLAN_ID` |  |  |
| `GL_JOURNAL_ID` | `ADEMPIERE__C_REVENUERECOGNITION_RUN.GL_JOURNAL_ID` |  |  |
| `RECOGNIZEDAMT` | `ADEMPIERE__C_REVENUERECOGNITION_RUN.RECOGNIZEDAMT` |  |  |
| `C_REVENUERECOGNITION_RUN_UU` | `ADEMPIERE__C_REVENUERECOGNITION_RUN.C_REVENUERECOGNITION_RUN_UU` |  |  |
| `DATERECOGNIZED` | `ADEMPIERE__C_REVENUERECOGNITION_RUN.DATERECOGNIZED` |  |  |
| `C_REVENUERECOG_SERVICE_ID` | `ADEMPIERE__C_REVENUERECOGNITION_RUN.C_REVENUERECOG_SERVICE_ID` |  |  |
