---
title: "ADEMPIERE.C_DEPOSITBATCHLINE"
order: 517
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.fd53d4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_DEPOSITBATCHLINE

<!-- ekos:manual id="source-adempiere.c_depositbatchline" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `C_PAYMENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_PAYMENT.C_PAYMENT_ID](../../source/tables/adempiere.c_payment.md) |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 7 | `LINE` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `PAYAMT` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 9 | `PROCESSED` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 10 | `PROCESSING` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 11 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 12 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `C_DEPOSITBATCH_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_DEPOSITBATCH.C_DEPOSITBATCH_ID](../../source/tables/adempiere.c_depositbatch.md) |  |  |  |
| 14 | `C_DEPOSITBATCHLINE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 15 | `C_DEPOSITBATCHLINE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_DEPOSITBATCH](../../source/tables/adempiere.c_depositbatch.md) | C_DEPOSITBATCH_ID → C_DEPOSITBATCH_ID | CDEPOSITBATCH_CDEPOSITBATCHLIN |
| → references | [ADEMPIERE.C_PAYMENT](../../source/tables/adempiere.c_payment.md) | C_PAYMENT_ID → C_PAYMENT_ID | CPAYMENT_CDEPOSITBATCHLINE |

```mermaid
erDiagram
  ADEMPIERE_C_DEPOSITBATCHLINE {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER C_PAYMENT_ID FK
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    NUMBER LINE
    NUMBER PAYAMT
    CHAR PROCESSED
    CHAR PROCESSING
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER C_DEPOSITBATCH_ID FK
    NUMBER C_DEPOSITBATCHLINE_ID PK
    VARCHAR2 C_DEPOSITBATCHLINE_UU
  }
  ADEMPIERE_C_DEPOSITBATCH {
    NUMBER C_BANKACCOUNT_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_DEPOSITBATCH_ID PK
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
  ADEMPIERE_C_DEPOSITBATCHLINE }o--|| ADEMPIERE_C_DEPOSITBATCH : "C_DEPOSITBATCH_ID"
  ADEMPIERE_C_DEPOSITBATCHLINE }o--|| ADEMPIERE_C_PAYMENT : "C_PAYMENT_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_C_DEPOSITBATCH : "C_DEPOSITBATCH_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_C_PAYMENT : "REF_PAYMENT_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_C_PAYMENT : "REVERSAL_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_DEPOSITBATCHLINE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_app, deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_DEPOSITBATCHLINE](../../target/silver/tables/adempiere__c_depositbatchline.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__C_DEPOSITBATCHLINE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_DEPOSITBATCHLINE.AD_ORG_ID` |  |  |
| `C_PAYMENT_ID` | `ADEMPIERE__C_DEPOSITBATCHLINE.C_PAYMENT_ID` |  |  |
| `CREATED` | `ADEMPIERE__C_DEPOSITBATCHLINE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_DEPOSITBATCHLINE.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_DEPOSITBATCHLINE.ISACTIVE` |  |  |
| `LINE` | `ADEMPIERE__C_DEPOSITBATCHLINE.LINE` |  |  |
| `PAYAMT` | `ADEMPIERE__C_DEPOSITBATCHLINE.PAYAMT` |  |  |
| `PROCESSED` | `ADEMPIERE__C_DEPOSITBATCHLINE.PROCESSED` |  |  |
| `PROCESSING` | `ADEMPIERE__C_DEPOSITBATCHLINE.PROCESSING` |  |  |
| `UPDATED` | `ADEMPIERE__C_DEPOSITBATCHLINE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_DEPOSITBATCHLINE.UPDATEDBY` |  |  |
| `C_DEPOSITBATCH_ID` | `ADEMPIERE__C_DEPOSITBATCHLINE.C_DEPOSITBATCH_ID` |  |  |
| `C_DEPOSITBATCHLINE_ID` | `ADEMPIERE__C_DEPOSITBATCHLINE.C_DEPOSITBATCHLINE_ID` |  |  |
| `C_DEPOSITBATCHLINE_UU` | `ADEMPIERE__C_DEPOSITBATCHLINE.C_DEPOSITBATCHLINE_UU` |  |  |
