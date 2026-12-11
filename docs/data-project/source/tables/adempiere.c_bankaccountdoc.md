---
title: "ADEMPIERE.C_BANKACCOUNTDOC"
order: 461
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.956c18
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_BANKACCOUNTDOC

<!-- ekos:manual id="source-adempiere.c_bankaccountdoc" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_BANKACCOUNTDOC_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `C_BANKACCOUNT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_BANKACCOUNT.C_BANKACCOUNT_ID](../../source/tables/adempiere.c_bankaccount.md) |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 12 | `PAYMENTRULE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 13 | `CURRENTNEXT` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 14 | `CHECK_PRINTFORMAT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_PRINTFORMAT.AD_PRINTFORMAT_ID](../../source/tables/adempiere.ad_printformat.md) |  |  |  |
| 15 | `C_BANKACCOUNTDOC_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_PRINTFORMAT](../../source/tables/adempiere.ad_printformat.md) | CHECK_PRINTFORMAT_ID → AD_PRINTFORMAT_ID | ADPRINTFORMAT_CBANKACCOUNTDOC |
| → references | [ADEMPIERE.C_BANKACCOUNT](../../source/tables/adempiere.c_bankaccount.md) | C_BANKACCOUNT_ID → C_BANKACCOUNT_ID | CBANKACCOUNT_CBADOC |

```mermaid
erDiagram
  ADEMPIERE_C_BANKACCOUNTDOC {
    NUMBER C_BANKACCOUNTDOC_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER C_BANKACCOUNT_ID FK
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    CHAR PAYMENTRULE
    NUMBER CURRENTNEXT
    NUMBER CHECK_PRINTFORMAT_ID FK
    VARCHAR2 C_BANKACCOUNTDOC_UU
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
  ADEMPIERE_C_BANKACCOUNT {
    NUMBER C_BANKACCOUNT_ID PK
    NUMBER C_BANK_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_C_BANKACCOUNTDOC }o--o| ADEMPIERE_AD_PRINTFORMAT : "CHECK_PRINTFORMAT_ID"
  ADEMPIERE_C_BANKACCOUNTDOC }o--|| ADEMPIERE_C_BANKACCOUNT : "C_BANKACCOUNT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_BANKACCOUNTDOC` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 2 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__C_BANKACCOUNTDOC](../../target/silver/tables/adempiere__c_bankaccountdoc.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_BANKACCOUNTDOC_ID` | `ADEMPIERE__C_BANKACCOUNTDOC.C_BANKACCOUNTDOC_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_BANKACCOUNTDOC.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_BANKACCOUNTDOC.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_BANKACCOUNTDOC.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_BANKACCOUNTDOC.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_BANKACCOUNTDOC.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_BANKACCOUNTDOC.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_BANKACCOUNTDOC.UPDATEDBY` |  |  |
| `C_BANKACCOUNT_ID` | `ADEMPIERE__C_BANKACCOUNTDOC.C_BANKACCOUNT_ID` |  |  |
| `NAME` | `ADEMPIERE__C_BANKACCOUNTDOC.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_BANKACCOUNTDOC.DESCRIPTION` |  |  |
| `PAYMENTRULE` | `ADEMPIERE__C_BANKACCOUNTDOC.PAYMENTRULE` |  |  |
| `CURRENTNEXT` | `ADEMPIERE__C_BANKACCOUNTDOC.CURRENTNEXT` |  |  |
| `CHECK_PRINTFORMAT_ID` | `ADEMPIERE__C_BANKACCOUNTDOC.CHECK_PRINTFORMAT_ID` |  |  |
| `C_BANKACCOUNTDOC_UU` | `ADEMPIERE__C_BANKACCOUNTDOC.C_BANKACCOUNTDOC_UU` |  |  |
