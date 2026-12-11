---
title: "ADEMPIERE.GL_FUNDRESTRICTION"
order: 660
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.fb9352
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.GL_FUNDRESTRICTION

<!-- ekos:manual id="source-adempiere.gl_fundrestriction" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `GL_FUNDRESTRICTION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `GL_FUND_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.GL_FUND.GL_FUND_ID](../../source/tables/adempiere.gl_fund.md) |  |  |  |
| 12 | `C_ELEMENTVALUE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_ELEMENTVALUE.C_ELEMENTVALUE_ID](../../source/tables/adempiere.c_elementvalue.md) |  |  |  |
| 13 | `GL_FUNDRESTRICTION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_ELEMENTVALUE](../../source/tables/adempiere.c_elementvalue.md) | C_ELEMENTVALUE_ID → C_ELEMENTVALUE_ID | CELEMENTVALUE_GLFUNDRESTR |
| → references | [ADEMPIERE.GL_FUND](../../source/tables/adempiere.gl_fund.md) | GL_FUND_ID → GL_FUND_ID | GLFUND_GLFUNDRESTRICTION |

```mermaid
erDiagram
  ADEMPIERE_GL_FUNDRESTRICTION {
    NUMBER GL_FUNDRESTRICTION_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER GL_FUND_ID FK
    NUMBER C_ELEMENTVALUE_ID FK
    VARCHAR2 GL_FUNDRESTRICTION_UU
  }
  ADEMPIERE_C_ELEMENTVALUE {
    NUMBER C_ELEMENTVALUE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_ELEMENT_ID FK
    NUMBER C_BANKACCOUNT_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_GL_FUND {
    NUMBER GL_FUND_ID PK
    NUMBER C_ACCTSCHEMA_ID FK
  }
  ADEMPIERE_GL_FUNDRESTRICTION }o--|| ADEMPIERE_C_ELEMENTVALUE : "C_ELEMENTVALUE_ID"
  ADEMPIERE_GL_FUNDRESTRICTION }o--|| ADEMPIERE_GL_FUND : "GL_FUND_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.GL_FUNDRESTRICTION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__GL_FUNDRESTRICTION](../../target/silver/tables/adempiere__gl_fundrestriction.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `GL_FUNDRESTRICTION_ID` | `ADEMPIERE__GL_FUNDRESTRICTION.GL_FUNDRESTRICTION_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__GL_FUNDRESTRICTION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__GL_FUNDRESTRICTION.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__GL_FUNDRESTRICTION.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__GL_FUNDRESTRICTION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__GL_FUNDRESTRICTION.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__GL_FUNDRESTRICTION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__GL_FUNDRESTRICTION.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__GL_FUNDRESTRICTION.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__GL_FUNDRESTRICTION.DESCRIPTION` |  |  |
| `GL_FUND_ID` | `ADEMPIERE__GL_FUNDRESTRICTION.GL_FUND_ID` |  |  |
| `C_ELEMENTVALUE_ID` | `ADEMPIERE__GL_FUNDRESTRICTION.C_ELEMENTVALUE_ID` |  |  |
| `GL_FUNDRESTRICTION_UU` | `ADEMPIERE__GL_FUNDRESTRICTION.GL_FUNDRESTRICTION_UU` |  |  |
