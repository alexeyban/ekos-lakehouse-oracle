---
title: "ADEMPIERE.GL_BUDGETCONTROL"
order: 654
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a94108
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.GL_BUDGETCONTROL

<!-- ekos:manual id="source-adempiere.gl_budgetcontrol" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `GL_BUDGETCONTROL_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `C_ACCTSCHEMA_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_ACCTSCHEMA.C_ACCTSCHEMA_ID](../../source/tables/adempiere.c_acctschema.md) |  |  |  |
| 13 | `GL_BUDGET_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.GL_BUDGET.GL_BUDGET_ID](../../source/tables/adempiere.gl_budget.md) |  |  |  |
| 14 | `COMMITMENTTYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 15 | `ISBEFOREAPPROVAL` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `BUDGETCONTROLSCOPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 17 | `GL_BUDGETCONTROL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_ACCTSCHEMA](../../source/tables/adempiere.c_acctschema.md) | C_ACCTSCHEMA_ID → C_ACCTSCHEMA_ID | CACCTSCHEMA_GLBUDGETCONTROL |
| → references | [ADEMPIERE.GL_BUDGET](../../source/tables/adempiere.gl_budget.md) | GL_BUDGET_ID → GL_BUDGET_ID | GLBUDGET_GLBUDGETCONTROL |

```mermaid
erDiagram
  ADEMPIERE_GL_BUDGETCONTROL {
    NUMBER GL_BUDGETCONTROL_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER GL_BUDGET_ID FK
    CHAR COMMITMENTTYPE
    CHAR ISBEFOREAPPROVAL
    CHAR BUDGETCONTROLSCOPE
    VARCHAR2 GL_BUDGETCONTROL_UU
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
  ADEMPIERE_GL_BUDGET {
    NUMBER GL_BUDGET_ID PK
  }
  ADEMPIERE_GL_BUDGETCONTROL }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_GL_BUDGETCONTROL }o--|| ADEMPIERE_GL_BUDGET : "GL_BUDGET_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.GL_BUDGETCONTROL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__GL_BUDGETCONTROL](../../target/silver/tables/adempiere__gl_budgetcontrol.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `GL_BUDGETCONTROL_ID` | `ADEMPIERE__GL_BUDGETCONTROL.GL_BUDGETCONTROL_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__GL_BUDGETCONTROL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__GL_BUDGETCONTROL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__GL_BUDGETCONTROL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__GL_BUDGETCONTROL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__GL_BUDGETCONTROL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__GL_BUDGETCONTROL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__GL_BUDGETCONTROL.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__GL_BUDGETCONTROL.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__GL_BUDGETCONTROL.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__GL_BUDGETCONTROL.HELP` |  |  |
| `C_ACCTSCHEMA_ID` | `ADEMPIERE__GL_BUDGETCONTROL.C_ACCTSCHEMA_ID` |  |  |
| `GL_BUDGET_ID` | `ADEMPIERE__GL_BUDGETCONTROL.GL_BUDGET_ID` |  |  |
| `COMMITMENTTYPE` | `ADEMPIERE__GL_BUDGETCONTROL.COMMITMENTTYPE` |  |  |
| `ISBEFOREAPPROVAL` | `ADEMPIERE__GL_BUDGETCONTROL.ISBEFOREAPPROVAL` |  |  |
| `BUDGETCONTROLSCOPE` | `ADEMPIERE__GL_BUDGETCONTROL.BUDGETCONTROLSCOPE` |  |  |
| `GL_BUDGETCONTROL_UU` | `ADEMPIERE__GL_BUDGETCONTROL.GL_BUDGETCONTROL_UU` |  |  |
