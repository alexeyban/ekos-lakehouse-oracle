---
title: "ADEMPIERE.C_BANKACCOUNT_PROCESSOR"
order: 463
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.359c26
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_BANKACCOUNT_PROCESSOR

<!-- ekos:manual id="source-adempiere.c_bankaccount_processor" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `C_BANKACCOUNT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_BANKACCOUNT.C_BANKACCOUNT_ID](../../source/tables/adempiere.c_bankaccount.md) |  |  |  |
| 4 | `C_BANKACCOUNT_PROCESSOR_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 5 | `C_PAYMENTPROCESSOR_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_PAYMENTPROCESSOR.C_PAYMENTPROCESSOR_ID](../../source/tables/adempiere.c_paymentprocessor.md) |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 10 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `ACCEPTAMEX` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `ACCEPTATM` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `ACCEPTCHECK` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `ACCEPTCORPORATE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `ACCEPTDINERS` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `ACCEPTDIRECTDEBIT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 17 | `ACCEPTDIRECTDEPOSIT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 18 | `ACCEPTDISCOVER` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 19 | `ACCEPTMC` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 20 | `ACCEPTVISA` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 21 | `PARTNERID` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 22 | `VENDORID` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 23 | `USERID` | `VARCHAR2(100 CHAR)` | NOT NULL | yes |  |  |  |  |  |
| 24 | `PASSWORD` | `VARCHAR2(60 CHAR)` | NOT NULL | yes |  |  |  | credential |  |
| 25 | `MINIMUMAMT` | `NUMBER` | null | yes |  |  |  |  |  |
| 26 | `C_CURRENCY_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.C_CURRENCY.C_CURRENCY_ID](../../source/tables/adempiere.c_currency.md) |  |  |  |
| 27 | `REQUIREVV` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_BANKACCOUNT](../../source/tables/adempiere.c_bankaccount.md) | C_BANKACCOUNT_ID → C_BANKACCOUNT_ID | CBANKACCOUNT_CBANKACCOUNTPROCE |
| → references | [ADEMPIERE.C_CURRENCY](../../source/tables/adempiere.c_currency.md) | C_CURRENCY_ID → C_CURRENCY_ID | CCURRENCY_CBANKACCOUNTPROCESSO |
| → references | [ADEMPIERE.C_PAYMENTPROCESSOR](../../source/tables/adempiere.c_paymentprocessor.md) | C_PAYMENTPROCESSOR_ID → C_PAYMENTPROCESSOR_ID | CPAYMENTPROCESSOR_CBANKACCOUNT |

```mermaid
erDiagram
  ADEMPIERE_C_BANKACCOUNT_PROCESSOR {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER C_BANKACCOUNT_ID PK,FK
    VARCHAR2 C_BANKACCOUNT_PROCESSOR_UU
    NUMBER C_PAYMENTPROCESSOR_ID PK,FK
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR ACCEPTAMEX
    CHAR ACCEPTATM
    CHAR ACCEPTCHECK
    CHAR ACCEPTCORPORATE
    CHAR ACCEPTDINERS
    CHAR ACCEPTDIRECTDEBIT
    CHAR ACCEPTDIRECTDEPOSIT
    CHAR ACCEPTDISCOVER
    CHAR ACCEPTMC
    CHAR ACCEPTVISA
    VARCHAR2 PARTNERID
    VARCHAR2 VENDORID
    VARCHAR2 USERID
    VARCHAR2 PASSWORD
    NUMBER MINIMUMAMT
    NUMBER C_CURRENCY_ID FK
    CHAR REQUIREVV
  }
  ADEMPIERE_C_BANKACCOUNT {
    NUMBER C_BANKACCOUNT_ID PK
    NUMBER C_BANK_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_C_CURRENCY {
    NUMBER C_CURRENCY_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_C_PAYMENTPROCESSOR {
    NUMBER C_PAYMENTPROCESSOR_ID PK
    NUMBER C_BANKACCOUNT_ID FK
    NUMBER AD_SEQUENCE_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_C_BANKACCOUNT_PROCESSOR }o--|| ADEMPIERE_C_BANKACCOUNT : "C_BANKACCOUNT_ID"
  ADEMPIERE_C_BANKACCOUNT_PROCESSOR }o--o| ADEMPIERE_C_CURRENCY : "C_CURRENCY_ID"
  ADEMPIERE_C_BANKACCOUNT_PROCESSOR }o--|| ADEMPIERE_C_PAYMENTPROCESSOR : "C_PAYMENTPROCESSOR_ID"
  ADEMPIERE_C_BANKACCOUNT }o--|| ADEMPIERE_C_CURRENCY : "C_CURRENCY_ID"
  ADEMPIERE_C_PAYMENTPROCESSOR }o--o| ADEMPIERE_C_BANKACCOUNT : "C_BANKACCOUNT_ID"
  ADEMPIERE_C_PAYMENTPROCESSOR }o--o| ADEMPIERE_C_CURRENCY : "C_CURRENCY_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_BANKACCOUNT_PROCESSOR` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_BANKACCOUNT_PROCESSOR](../../target/silver/tables/adempiere__c_bankaccount_processor.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__C_BANKACCOUNT_PROCESSOR.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_BANKACCOUNT_PROCESSOR.AD_ORG_ID` |  |  |
| `C_BANKACCOUNT_ID` | `ADEMPIERE__C_BANKACCOUNT_PROCESSOR.C_BANKACCOUNT_ID` |  |  |
| `C_BANKACCOUNT_PROCESSOR_UU` | `ADEMPIERE__C_BANKACCOUNT_PROCESSOR.C_BANKACCOUNT_PROCESSOR_UU` |  |  |
| `C_PAYMENTPROCESSOR_ID` | `ADEMPIERE__C_BANKACCOUNT_PROCESSOR.C_PAYMENTPROCESSOR_ID` |  |  |
| `CREATED` | `ADEMPIERE__C_BANKACCOUNT_PROCESSOR.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_BANKACCOUNT_PROCESSOR.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_BANKACCOUNT_PROCESSOR.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__C_BANKACCOUNT_PROCESSOR.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_BANKACCOUNT_PROCESSOR.UPDATEDBY` |  |  |
| `ACCEPTAMEX` | `ADEMPIERE__C_BANKACCOUNT_PROCESSOR.ACCEPTAMEX` |  |  |
| `ACCEPTATM` | `ADEMPIERE__C_BANKACCOUNT_PROCESSOR.ACCEPTATM` |  |  |
| `ACCEPTCHECK` | `ADEMPIERE__C_BANKACCOUNT_PROCESSOR.ACCEPTCHECK` |  |  |
| `ACCEPTCORPORATE` | `ADEMPIERE__C_BANKACCOUNT_PROCESSOR.ACCEPTCORPORATE` |  |  |
| `ACCEPTDINERS` | `ADEMPIERE__C_BANKACCOUNT_PROCESSOR.ACCEPTDINERS` |  |  |
| `ACCEPTDIRECTDEBIT` | `ADEMPIERE__C_BANKACCOUNT_PROCESSOR.ACCEPTDIRECTDEBIT` |  |  |
| `ACCEPTDIRECTDEPOSIT` | `ADEMPIERE__C_BANKACCOUNT_PROCESSOR.ACCEPTDIRECTDEPOSIT` |  |  |
| `ACCEPTDISCOVER` | `ADEMPIERE__C_BANKACCOUNT_PROCESSOR.ACCEPTDISCOVER` |  |  |
| `ACCEPTMC` | `ADEMPIERE__C_BANKACCOUNT_PROCESSOR.ACCEPTMC` |  |  |
| `ACCEPTVISA` | `ADEMPIERE__C_BANKACCOUNT_PROCESSOR.ACCEPTVISA` |  |  |
| `PARTNERID` | `ADEMPIERE__C_BANKACCOUNT_PROCESSOR.PARTNERID` |  |  |
| `VENDORID` | `ADEMPIERE__C_BANKACCOUNT_PROCESSOR.VENDORID` |  |  |
| `USERID` | `ADEMPIERE__C_BANKACCOUNT_PROCESSOR.USERID` |  |  |
| `PASSWORD` | `ADEMPIERE__C_BANKACCOUNT_PROCESSOR.PASSWORD` |  |  |
| `MINIMUMAMT` | `ADEMPIERE__C_BANKACCOUNT_PROCESSOR.MINIMUMAMT` |  |  |
| `C_CURRENCY_ID` | `ADEMPIERE__C_BANKACCOUNT_PROCESSOR.C_CURRENCY_ID` |  |  |
| `REQUIREVV` | `ADEMPIERE__C_BANKACCOUNT_PROCESSOR.REQUIREVV` |  |  |
