---
title: "ADEMPIERE.C_PAYMENTBATCH"
order: 562
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.5fc534
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_PAYMENTBATCH

For Batch Processing (usually payments or direct debit)

<!-- ekos:manual id="source-adempiere.c_paymentbatch" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_PAYMENTBATCH_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `C_PAYMENTPROCESSOR_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_PAYMENTPROCESSOR.C_PAYMENTPROCESSOR_ID](../../source/tables/adempiere.c_paymentprocessor.md) |  |  |  |
| 11 | `DOCUMENTNO` | `VARCHAR2(30 CHAR)` | null |  |  |  |  |  |  |
| 12 | `PROCESSINGDATE` | `DATE` | null |  |  |  |  |  |  |
| 13 | `PROCESSING` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 14 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `C_PAYMENTBATCH_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_PAYMENTPROCESSOR](../../source/tables/adempiere.c_paymentprocessor.md) | C_PAYMENTPROCESSOR_ID → C_PAYMENTPROCESSOR_ID | CPAYMTPROCESSOR_CPAYMTBATCH |
| ← referenced by | [ADEMPIERE.C_PAYMENT](../../source/tables/adempiere.c_payment.md) | C_PAYMENTBATCH_ID → C_PAYMENTBATCH_ID | CPAYMENTBATCH_CPAYMENT |
| ← referenced by | [ADEMPIERE.C_PAYMENTTRANSACTION](../../source/tables/adempiere.c_paymenttransaction.md) | C_PAYMENTBATCH_ID → C_PAYMENTBATCH_ID | CPAYMENTBATCH_CPAYMENTTRANSACT |

```mermaid
erDiagram
  ADEMPIERE_C_PAYMENTBATCH {
    NUMBER C_PAYMENTBATCH_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    NUMBER C_PAYMENTPROCESSOR_ID FK
    VARCHAR2 DOCUMENTNO
    DATE PROCESSINGDATE
    CHAR PROCESSING
    CHAR PROCESSED
    VARCHAR2 C_PAYMENTBATCH_UU
  }
  ADEMPIERE_C_PAYMENTPROCESSOR {
    NUMBER C_PAYMENTPROCESSOR_ID PK
    NUMBER C_BANKACCOUNT_ID FK
    NUMBER AD_SEQUENCE_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_C_PAYMENT {
    NUMBER C_PAYMENT_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_BANKACCOUNT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER C_BP_BANKACCOUNT_ID FK
    NUMBER C_PAYMENTBATCH_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER C_CONVERSIONTYPE_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER REF_PAYMENT_ID FK
    NUMBER REVERSAL_ID FK
    NUMBER C_CASHBOOK_ID FK
    NUMBER C_POSTENDERTYPE_ID FK
    NUMBER C_PAYMENTPROCESSOR_ID FK
    NUMBER C_DEPOSITBATCH_ID FK
    NUMBER C_BANKTRANSFER_ID FK
  }
  ADEMPIERE_C_PAYMENTTRANSACTION {
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_BANKACCOUNT_ID FK
    NUMBER C_BP_BANKACCOUNT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_CASHBOOK_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_CONVERSIONTYPE_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_PAYMENT_ID FK
    NUMBER C_PAYMENTBATCH_ID FK
    NUMBER C_PAYMENTPROCESSOR_ID FK
    NUMBER C_PAYMENTTRANSACTION_ID PK
    NUMBER C_POSTENDERTYPE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER REF_PAYMENTTRANSACTION_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
  }
  ADEMPIERE_C_PAYMENTBATCH }o--o| ADEMPIERE_C_PAYMENTPROCESSOR : "C_PAYMENTPROCESSOR_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_C_PAYMENTBATCH : "C_PAYMENTBATCH_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_C_PAYMENTPROCESSOR : "C_PAYMENTPROCESSOR_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_C_PAYMENT : "REF_PAYMENT_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_C_PAYMENT : "REVERSAL_ID"
  ADEMPIERE_C_PAYMENTTRANSACTION }o--o| ADEMPIERE_C_PAYMENTBATCH : "C_PAYMENTBATCH_ID"
  ADEMPIERE_C_PAYMENTTRANSACTION }o--o| ADEMPIERE_C_PAYMENTPROCESSOR : "C_PAYMENTPROCESSOR_ID"
  ADEMPIERE_C_PAYMENTTRANSACTION }o--o| ADEMPIERE_C_PAYMENT : "C_PAYMENT_ID"
  ADEMPIERE_C_PAYMENTTRANSACTION }o--o| ADEMPIERE_C_PAYMENTTRANSACTION : "REF_PAYMENTTRANSACTION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_PAYMENTBATCH` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_PAYMENTBATCH](../../target/silver/tables/adempiere__c_paymentbatch.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_PAYMENTBATCH_ID` | `ADEMPIERE__C_PAYMENTBATCH.C_PAYMENTBATCH_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_PAYMENTBATCH.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_PAYMENTBATCH.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_PAYMENTBATCH.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_PAYMENTBATCH.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_PAYMENTBATCH.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_PAYMENTBATCH.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_PAYMENTBATCH.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_PAYMENTBATCH.NAME` |  |  |
| `C_PAYMENTPROCESSOR_ID` | `ADEMPIERE__C_PAYMENTBATCH.C_PAYMENTPROCESSOR_ID` |  |  |
| `DOCUMENTNO` | `ADEMPIERE__C_PAYMENTBATCH.DOCUMENTNO` |  |  |
| `PROCESSINGDATE` | `ADEMPIERE__C_PAYMENTBATCH.PROCESSINGDATE` |  |  |
| `PROCESSING` | `ADEMPIERE__C_PAYMENTBATCH.PROCESSING` |  |  |
| `PROCESSED` | `ADEMPIERE__C_PAYMENTBATCH.PROCESSED` |  |  |
| `C_PAYMENTBATCH_UU` | `ADEMPIERE__C_PAYMENTBATCH.C_PAYMENTBATCH_UU` |  |  |
