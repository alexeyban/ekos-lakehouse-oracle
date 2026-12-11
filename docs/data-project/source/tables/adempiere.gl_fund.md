---
title: "ADEMPIERE.GL_FUND"
order: 659
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.f1b166
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.GL_FUND

<!-- ekos:manual id="source-adempiere.gl_fund" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `GL_FUND_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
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
| 13 | `AMT` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 14 | `DATEFROM` | `DATE` | null |  |  |  |  |  |  |
| 15 | `DATETO` | `DATE` | null |  |  |  |  |  |  |
| 16 | `GL_FUND_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_ACCTSCHEMA](../../source/tables/adempiere.c_acctschema.md) | C_ACCTSCHEMA_ID → C_ACCTSCHEMA_ID | CACCTSCHEMA_GLFUND |
| ← referenced by | [ADEMPIERE.GL_FUNDRESTRICTION](../../source/tables/adempiere.gl_fundrestriction.md) | GL_FUND_ID → GL_FUND_ID | GLFUND_GLFUNDRESTRICTION |

```mermaid
erDiagram
  ADEMPIERE_GL_FUND {
    NUMBER GL_FUND_ID PK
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
    NUMBER AMT
    DATE DATEFROM
    DATE DATETO
    VARCHAR2 GL_FUND_UU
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
  ADEMPIERE_GL_FUNDRESTRICTION {
    NUMBER GL_FUNDRESTRICTION_ID PK
    NUMBER GL_FUND_ID FK
    NUMBER C_ELEMENTVALUE_ID FK
  }
  ADEMPIERE_GL_FUND }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_GL_FUNDRESTRICTION }o--|| ADEMPIERE_GL_FUND : "GL_FUND_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.GL_FUND` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__GL_FUND](../../target/silver/tables/adempiere__gl_fund.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `GL_FUND_ID` | `ADEMPIERE__GL_FUND.GL_FUND_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__GL_FUND.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__GL_FUND.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__GL_FUND.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__GL_FUND.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__GL_FUND.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__GL_FUND.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__GL_FUND.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__GL_FUND.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__GL_FUND.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__GL_FUND.HELP` |  |  |
| `C_ACCTSCHEMA_ID` | `ADEMPIERE__GL_FUND.C_ACCTSCHEMA_ID` |  |  |
| `AMT` | `ADEMPIERE__GL_FUND.AMT` |  |  |
| `DATEFROM` | `ADEMPIERE__GL_FUND.DATEFROM` |  |  |
| `DATETO` | `ADEMPIERE__GL_FUND.DATETO` |  |  |
| `GL_FUND_UU` | `ADEMPIERE__GL_FUND.GL_FUND_UU` |  |  |
