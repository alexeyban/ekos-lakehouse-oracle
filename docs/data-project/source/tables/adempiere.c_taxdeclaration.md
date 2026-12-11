---
title: "ADEMPIERE.C_TAXDECLARATION"
order: 621
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.dc567f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_TAXDECLARATION

<!-- ekos:manual id="source-adempiere.c_taxdeclaration" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_TAXDECLARATION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `DATETRX` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 12 | `DATEFROM` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 13 | `DATETO` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 14 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 15 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `C_TAXDECLARATION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.C_TAXDECLARATIONACCT](../../source/tables/adempiere.c_taxdeclarationacct.md) | C_TAXDECLARATION_ID → C_TAXDECLARATION_ID | CTAXDECL_CTAXDECLACCT |
| ← referenced by | [ADEMPIERE.C_TAXDECLARATIONLINE](../../source/tables/adempiere.c_taxdeclarationline.md) | C_TAXDECLARATION_ID → C_TAXDECLARATION_ID | CTAXDECLARATION_CTAXDECLLINE |

```mermaid
erDiagram
  ADEMPIERE_C_TAXDECLARATION {
    NUMBER C_TAXDECLARATION_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    DATE DATETRX
    DATE DATEFROM
    DATE DATETO
    CHAR PROCESSING
    CHAR PROCESSED
    VARCHAR2 C_TAXDECLARATION_UU
  }
  ADEMPIERE_C_TAXDECLARATIONACCT {
    NUMBER C_TAXDECLARATIONACCT_ID PK
    NUMBER C_TAXDECLARATION_ID FK
    NUMBER FACT_ACCT_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
  }
  ADEMPIERE_C_TAXDECLARATIONLINE {
    NUMBER C_TAXDECLARATIONLINE_ID PK
    NUMBER C_TAXDECLARATION_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_TAX_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER C_INVOICELINE_ID FK
    NUMBER C_ALLOCATIONLINE_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_C_TAXDECLARATIONACCT }o--|| ADEMPIERE_C_TAXDECLARATION : "C_TAXDECLARATION_ID"
  ADEMPIERE_C_TAXDECLARATIONLINE }o--|| ADEMPIERE_C_TAXDECLARATION : "C_TAXDECLARATION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_TAXDECLARATION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_TAXDECLARATION](../../target/silver/tables/adempiere__c_taxdeclaration.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_TAXDECLARATION_ID` | `ADEMPIERE__C_TAXDECLARATION.C_TAXDECLARATION_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_TAXDECLARATION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_TAXDECLARATION.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_TAXDECLARATION.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_TAXDECLARATION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_TAXDECLARATION.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_TAXDECLARATION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_TAXDECLARATION.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_TAXDECLARATION.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_TAXDECLARATION.DESCRIPTION` |  |  |
| `DATETRX` | `ADEMPIERE__C_TAXDECLARATION.DATETRX` |  |  |
| `DATEFROM` | `ADEMPIERE__C_TAXDECLARATION.DATEFROM` |  |  |
| `DATETO` | `ADEMPIERE__C_TAXDECLARATION.DATETO` |  |  |
| `PROCESSING` | `ADEMPIERE__C_TAXDECLARATION.PROCESSING` |  |  |
| `PROCESSED` | `ADEMPIERE__C_TAXDECLARATION.PROCESSED` |  |  |
| `C_TAXDECLARATION_UU` | `ADEMPIERE__C_TAXDECLARATION.C_TAXDECLARATION_UU` |  |  |
