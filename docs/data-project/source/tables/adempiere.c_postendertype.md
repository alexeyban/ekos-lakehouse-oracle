---
title: "ADEMPIERE.C_POSTENDERTYPE"
order: 578
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.23acf5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_POSTENDERTYPE

<!-- ekos:manual id="source-adempiere.c_postendertype" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `C_POSTENDERTYPE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 4 | `C_POSTENDERTYPE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 8 | `HELP` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 9 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 10 | `ISGUARANTEE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `ISPOSTDATED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 13 | `TENDERTYPE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 14 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 15 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 16 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.C_PAYMENT](../../source/tables/adempiere.c_payment.md) | C_POSTENDERTYPE_ID → C_POSTENDERTYPE_ID | CPOSTENDERTYPE_CPAYMENT |
| ← referenced by | [ADEMPIERE.C_PAYMENTTRANSACTION](../../source/tables/adempiere.c_paymenttransaction.md) | C_POSTENDERTYPE_ID → C_POSTENDERTYPE_ID | CPOSTENDERTYPE_CPAYMENTTRANSAC |
| ← referenced by | [ADEMPIERE.C_POSPAYMENT](../../source/tables/adempiere.c_pospayment.md) | C_POSTENDERTYPE_ID → C_POSTENDERTYPE_ID | CPOSTENDERTYPE_CPOSPAYMENT |

```mermaid
erDiagram
  ADEMPIERE_C_POSTENDERTYPE {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER C_POSTENDERTYPE_ID PK
    VARCHAR2 C_POSTENDERTYPE_UU
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    CHAR ISACTIVE
    CHAR ISGUARANTEE
    CHAR ISPOSTDATED
    VARCHAR2 NAME
    CHAR TENDERTYPE
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 VALUE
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
  ADEMPIERE_C_POSPAYMENT {
    NUMBER C_ORDER_ID FK
    NUMBER C_PAYMENT_ID FK
    NUMBER C_POSPAYMENT_ID PK
    NUMBER C_POSTENDERTYPE_ID FK
  }
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_C_POSTENDERTYPE : "C_POSTENDERTYPE_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_C_PAYMENT : "REF_PAYMENT_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_C_PAYMENT : "REVERSAL_ID"
  ADEMPIERE_C_PAYMENTTRANSACTION }o--o| ADEMPIERE_C_PAYMENT : "C_PAYMENT_ID"
  ADEMPIERE_C_PAYMENTTRANSACTION }o--o| ADEMPIERE_C_POSTENDERTYPE : "C_POSTENDERTYPE_ID"
  ADEMPIERE_C_PAYMENTTRANSACTION }o--o| ADEMPIERE_C_PAYMENTTRANSACTION : "REF_PAYMENTTRANSACTION_ID"
  ADEMPIERE_C_POSPAYMENT }o--o| ADEMPIERE_C_PAYMENT : "C_PAYMENT_ID"
  ADEMPIERE_C_POSPAYMENT }o--|| ADEMPIERE_C_POSTENDERTYPE : "C_POSTENDERTYPE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_POSTENDERTYPE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_POSTENDERTYPE](../../target/silver/tables/adempiere__c_postendertype.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__C_POSTENDERTYPE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_POSTENDERTYPE.AD_ORG_ID` |  |  |
| `C_POSTENDERTYPE_ID` | `ADEMPIERE__C_POSTENDERTYPE.C_POSTENDERTYPE_ID` |  |  |
| `C_POSTENDERTYPE_UU` | `ADEMPIERE__C_POSTENDERTYPE.C_POSTENDERTYPE_UU` |  |  |
| `CREATED` | `ADEMPIERE__C_POSTENDERTYPE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_POSTENDERTYPE.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_POSTENDERTYPE.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__C_POSTENDERTYPE.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_POSTENDERTYPE.ISACTIVE` |  |  |
| `ISGUARANTEE` | `ADEMPIERE__C_POSTENDERTYPE.ISGUARANTEE` |  |  |
| `ISPOSTDATED` | `ADEMPIERE__C_POSTENDERTYPE.ISPOSTDATED` |  |  |
| `NAME` | `ADEMPIERE__C_POSTENDERTYPE.NAME` |  |  |
| `TENDERTYPE` | `ADEMPIERE__C_POSTENDERTYPE.TENDERTYPE` |  |  |
| `UPDATED` | `ADEMPIERE__C_POSTENDERTYPE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_POSTENDERTYPE.UPDATEDBY` |  |  |
| `VALUE` | `ADEMPIERE__C_POSTENDERTYPE.VALUE` |  |  |
