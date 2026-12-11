---
title: "ADEMPIERE.A_ASSET_REVAL_ENTRY"
order: 375
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.296ff2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.A_ASSET_REVAL_ENTRY

<!-- ekos:manual id="source-adempiere.a_asset_reval_entry" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `A_ASSET_REVAL_ENTRY_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `A_EFFECTIVE_DATE` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 4 | `A_REVAL_CAL_METHOD` | `VARCHAR2(3 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 5 | `A_REVAL_MULTIPLIER` | `VARCHAR2(3 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 6 | `C_CURRENCY_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_CURRENCY.C_CURRENCY_ID](../../source/tables/adempiere.c_currency.md) |  |  |  |
| 7 | `C_PERIOD_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_PERIOD.C_PERIOD_ID](../../source/tables/adempiere.c_period.md) |  |  |  |
| 8 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `DATEDOC` | `DATE` | null | yes |  |  |  |  |  |
| 10 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 12 | `PROCESSING` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 13 | `PROCESSED` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 14 | `POSTINGTYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 15 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 16 | `GL_CATEGORY_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.GL_CATEGORY.GL_CATEGORY_ID](../../source/tables/adempiere.gl_category.md) |  |  |  |
| 17 | `DOCUMENTNO` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 18 | `DESCRIPTION` | `VARCHAR2(510 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 19 | `DATEACCT` | `DATE` | null | yes |  |  |  |  |  |
| 20 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 21 | `C_DOCTYPE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_DOCTYPE.C_DOCTYPE_ID](../../source/tables/adempiere.c_doctype.md) |  |  |  |
| 22 | `C_ACCTSCHEMA_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_ACCTSCHEMA.C_ACCTSCHEMA_ID](../../source/tables/adempiere.c_acctschema.md) |  |  |  |
| 23 | `A_REVAL_EFFECTIVE_DATE` | `VARCHAR2(2 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 24 | `A_REV_CODE` | `VARCHAR2(3 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 25 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 26 | `A_ASSET_REVAL_ENTRY_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_ACCTSCHEMA](../../source/tables/adempiere.c_acctschema.md) | C_ACCTSCHEMA_ID → C_ACCTSCHEMA_ID | CACCTSCHEMA_AASSETREVALENTRY |
| → references | [ADEMPIERE.C_CURRENCY](../../source/tables/adempiere.c_currency.md) | C_CURRENCY_ID → C_CURRENCY_ID | CCURRENCY_AASSETREVALENTRY |
| → references | [ADEMPIERE.C_DOCTYPE](../../source/tables/adempiere.c_doctype.md) | C_DOCTYPE_ID → C_DOCTYPE_ID | CDOCTYPE_AASSETREVALENTRY |
| → references | [ADEMPIERE.C_PERIOD](../../source/tables/adempiere.c_period.md) | C_PERIOD_ID → C_PERIOD_ID | CPERIOD_AASSETREVALENTRY |
| → references | [ADEMPIERE.GL_CATEGORY](../../source/tables/adempiere.gl_category.md) | GL_CATEGORY_ID → GL_CATEGORY_ID | GLCATEGORY_AASSETREVALENTRY |

```mermaid
erDiagram
  ADEMPIERE_A_ASSET_REVAL_ENTRY {
    NUMBER A_ASSET_REVAL_ENTRY_ID PK
    NUMBER AD_CLIENT_ID
    DATE A_EFFECTIVE_DATE
    VARCHAR2 A_REVAL_CAL_METHOD
    VARCHAR2 A_REVAL_MULTIPLIER
    NUMBER C_CURRENCY_ID FK
    NUMBER C_PERIOD_ID FK
    NUMBER CREATEDBY
    DATE DATEDOC
    NUMBER UPDATEDBY
    DATE UPDATED
    CHAR PROCESSING
    CHAR PROCESSED
    CHAR POSTINGTYPE
    CHAR ISACTIVE
    NUMBER GL_CATEGORY_ID FK
    VARCHAR2 DOCUMENTNO
    VARCHAR2 DESCRIPTION
    DATE DATEACCT
    DATE CREATED
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    VARCHAR2 A_REVAL_EFFECTIVE_DATE
    VARCHAR2 A_REV_CODE
    NUMBER AD_ORG_ID
    VARCHAR2 A_ASSET_REVAL_ENTRY_UU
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
  ADEMPIERE_C_CURRENCY {
    NUMBER C_CURRENCY_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_C_DOCTYPE {
    NUMBER C_DOCTYPE_ID PK
    NUMBER C_DOCTYPEPROFORMA_ID FK
    NUMBER C_DOCTYPESHIPMENT_ID FK
    NUMBER C_DOCTYPEINVOICE_ID FK
    NUMBER DOCNOSEQUENCE_ID FK
    NUMBER GL_CATEGORY_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER C_DOCTYPEDIFFERENCE_ID FK
    NUMBER DEFINITESEQUENCE_ID FK
  }
  ADEMPIERE_C_PERIOD {
    NUMBER C_PERIOD_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_YEAR_ID FK
  }
  ADEMPIERE_GL_CATEGORY {
    NUMBER GL_CATEGORY_ID PK
  }
  ADEMPIERE_A_ASSET_REVAL_ENTRY }o--o| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_A_ASSET_REVAL_ENTRY }o--|| ADEMPIERE_C_CURRENCY : "C_CURRENCY_ID"
  ADEMPIERE_A_ASSET_REVAL_ENTRY }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPE_ID"
  ADEMPIERE_A_ASSET_REVAL_ENTRY }o--o| ADEMPIERE_C_PERIOD : "C_PERIOD_ID"
  ADEMPIERE_A_ASSET_REVAL_ENTRY }o--o| ADEMPIERE_GL_CATEGORY : "GL_CATEGORY_ID"
  ADEMPIERE_C_ACCTSCHEMA }o--o| ADEMPIERE_C_PERIOD : "C_PERIOD_ID"
  ADEMPIERE_C_ACCTSCHEMA }o--|| ADEMPIERE_C_CURRENCY : "C_CURRENCY_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPEDIFFERENCE_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPEINVOICE_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPEPROFORMA_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPESHIPMENT_ID"
  ADEMPIERE_C_DOCTYPE }o--|| ADEMPIERE_GL_CATEGORY : "GL_CATEGORY_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.A_ASSET_REVAL_ENTRY` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__A_ASSET_REVAL_ENTRY](../../target/silver/tables/adempiere__a_asset_reval_entry.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `A_ASSET_REVAL_ENTRY_ID` | `ADEMPIERE__A_ASSET_REVAL_ENTRY.A_ASSET_REVAL_ENTRY_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__A_ASSET_REVAL_ENTRY.AD_CLIENT_ID` |  |  |
| `A_EFFECTIVE_DATE` | `ADEMPIERE__A_ASSET_REVAL_ENTRY.A_EFFECTIVE_DATE` |  |  |
| `A_REVAL_CAL_METHOD` | `ADEMPIERE__A_ASSET_REVAL_ENTRY.A_REVAL_CAL_METHOD` |  |  |
| `A_REVAL_MULTIPLIER` | `ADEMPIERE__A_ASSET_REVAL_ENTRY.A_REVAL_MULTIPLIER` |  |  |
| `C_CURRENCY_ID` | `ADEMPIERE__A_ASSET_REVAL_ENTRY.C_CURRENCY_ID` |  |  |
| `C_PERIOD_ID` | `ADEMPIERE__A_ASSET_REVAL_ENTRY.C_PERIOD_ID` |  |  |
| `CREATEDBY` | `ADEMPIERE__A_ASSET_REVAL_ENTRY.CREATEDBY` |  |  |
| `DATEDOC` | `ADEMPIERE__A_ASSET_REVAL_ENTRY.DATEDOC` |  |  |
| `UPDATEDBY` | `ADEMPIERE__A_ASSET_REVAL_ENTRY.UPDATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__A_ASSET_REVAL_ENTRY.UPDATED` |  |  |
| `PROCESSING` | `ADEMPIERE__A_ASSET_REVAL_ENTRY.PROCESSING` |  |  |
| `PROCESSED` | `ADEMPIERE__A_ASSET_REVAL_ENTRY.PROCESSED` |  |  |
| `POSTINGTYPE` | `ADEMPIERE__A_ASSET_REVAL_ENTRY.POSTINGTYPE` |  |  |
| `ISACTIVE` | `ADEMPIERE__A_ASSET_REVAL_ENTRY.ISACTIVE` |  |  |
| `GL_CATEGORY_ID` | `ADEMPIERE__A_ASSET_REVAL_ENTRY.GL_CATEGORY_ID` |  |  |
| `DOCUMENTNO` | `ADEMPIERE__A_ASSET_REVAL_ENTRY.DOCUMENTNO` |  |  |
| `DESCRIPTION` | `ADEMPIERE__A_ASSET_REVAL_ENTRY.DESCRIPTION` |  |  |
| `DATEACCT` | `ADEMPIERE__A_ASSET_REVAL_ENTRY.DATEACCT` |  |  |
| `CREATED` | `ADEMPIERE__A_ASSET_REVAL_ENTRY.CREATED` |  |  |
| `C_DOCTYPE_ID` | `ADEMPIERE__A_ASSET_REVAL_ENTRY.C_DOCTYPE_ID` |  |  |
| `C_ACCTSCHEMA_ID` | `ADEMPIERE__A_ASSET_REVAL_ENTRY.C_ACCTSCHEMA_ID` |  |  |
| `A_REVAL_EFFECTIVE_DATE` | `ADEMPIERE__A_ASSET_REVAL_ENTRY.A_REVAL_EFFECTIVE_DATE` |  |  |
| `A_REV_CODE` | `ADEMPIERE__A_ASSET_REVAL_ENTRY.A_REV_CODE` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__A_ASSET_REVAL_ENTRY.AD_ORG_ID` |  |  |
| `A_ASSET_REVAL_ENTRY_UU` | `ADEMPIERE__A_ASSET_REVAL_ENTRY.A_ASSET_REVAL_ENTRY_UU` |  |  |
