---
title: "ADEMPIERE.C_POSPAYMENT"
order: 577
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.9d314b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_POSPAYMENT

<!-- ekos:manual id="source-adempiere.c_pospayment" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `ACCOUNTNO` | `VARCHAR2(20 CHAR)` | null | yes |  |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `A_NAME` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 5 | `CHECKNO` | `VARCHAR2(20 CHAR)` | null | yes |  |  |  |  |  |
| 6 | `CHECKSTATUS` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 7 | `C_ORDER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_ORDER.C_ORDER_ID](../../source/tables/adempiere.c_order.md) |  |  |  |
| 8 | `C_PAYMENT_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.C_PAYMENT.C_PAYMENT_ID](../../source/tables/adempiere.c_payment.md) |  |  |  |
| 9 | `C_POSPAYMENT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 10 | `C_POSPAYMENT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 11 | `C_POSTENDERTYPE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_POSTENDERTYPE.C_POSTENDERTYPE_ID](../../source/tables/adempiere.c_postendertype.md) |  |  |  |
| 12 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 13 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 14 | `CREDITCARDNUMBER` | `VARCHAR2(20 CHAR)` | null | yes |  |  |  | paymentcard |  |
| 15 | `CREDITCARDTYPE` | `CHAR(1)` | null | yes |  |  |  | paymentcard |  |
| 16 | `DATEPROMISED` | `DATE` | null | yes |  |  |  |  |  |
| 17 | `DEPOSITGROUP` | `VARCHAR2(20 CHAR)` | null | yes |  |  |  |  |  |
| 18 | `HELP` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 19 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 20 | `ISPOSTDATED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 21 | `MICR` | `VARCHAR2(20 CHAR)` | null | yes |  |  |  |  |  |
| 22 | `PAYAMT` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 23 | `PROCESSED` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 24 | `ROUTINGNO` | `VARCHAR2(20 CHAR)` | null | yes |  |  |  |  |  |
| 25 | `TENDERTYPE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 26 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 27 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 28 | `VOICEAUTHCODE` | `VARCHAR2(20 CHAR)` | null | yes |  |  |  |  |  |
| 29 | `IBAN` | `VARCHAR2(40 CHAR)` | null | yes |  |  |  | bankaccount |  |
| 30 | `SWIFTCODE` | `VARCHAR2(20 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_ORDER](../../source/tables/adempiere.c_order.md) | C_ORDER_ID → C_ORDER_ID | CORDER_CPOSPAYMENT |
| → references | [ADEMPIERE.C_PAYMENT](../../source/tables/adempiere.c_payment.md) | C_PAYMENT_ID → C_PAYMENT_ID | CPAYMENT_CPOSPAYMENT |
| → references | [ADEMPIERE.C_POSTENDERTYPE](../../source/tables/adempiere.c_postendertype.md) | C_POSTENDERTYPE_ID → C_POSTENDERTYPE_ID | CPOSTENDERTYPE_CPOSPAYMENT |

```mermaid
erDiagram
  ADEMPIERE_C_POSPAYMENT {
    VARCHAR2 ACCOUNTNO
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    VARCHAR2 A_NAME
    VARCHAR2 CHECKNO
    CHAR CHECKSTATUS
    NUMBER C_ORDER_ID FK
    NUMBER C_PAYMENT_ID FK
    NUMBER C_POSPAYMENT_ID PK
    VARCHAR2 C_POSPAYMENT_UU
    NUMBER C_POSTENDERTYPE_ID FK
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 CREDITCARDNUMBER
    CHAR CREDITCARDTYPE
    DATE DATEPROMISED
    VARCHAR2 DEPOSITGROUP
    VARCHAR2 HELP
    CHAR ISACTIVE
    CHAR ISPOSTDATED
    VARCHAR2 MICR
    NUMBER PAYAMT
    CHAR PROCESSED
    VARCHAR2 ROUTINGNO
    CHAR TENDERTYPE
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 VOICEAUTHCODE
    VARCHAR2 IBAN
    VARCHAR2 SWIFTCODE
  }
  ADEMPIERE_C_ORDER {
    NUMBER C_ORDER_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_DOCTYPETARGET_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER M_SHIPPER_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_PAYMENT_ID FK
    NUMBER C_CASHLINE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER C_CONVERSIONTYPE_ID FK
    NUMBER BILL_BPARTNER_ID FK
    NUMBER BILL_LOCATION_ID FK
    NUMBER BILL_USER_ID FK
    NUMBER PAY_BPARTNER_ID FK
    NUMBER PAY_LOCATION_ID FK
    NUMBER REF_ORDER_ID FK
    NUMBER C_POS_ID FK
    NUMBER LINK_ORDER_ID FK
    NUMBER M_FREIGHTCATEGORY_ID FK
    NUMBER DROPSHIP_BPARTNER_ID FK
    NUMBER DROPSHIP_LOCATION_ID FK
    NUMBER DROPSHIP_USER_ID FK
    NUMBER C_ORDERSOURCE_ID FK
    NUMBER C_CASHPLANLINE_ID FK
    NUMBER C_OPPORTUNITY_ID FK
    NUMBER QUOTATIONORDER_ID FK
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
  ADEMPIERE_C_POSTENDERTYPE {
    NUMBER C_POSTENDERTYPE_ID PK
  }
  ADEMPIERE_C_POSPAYMENT }o--|| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_C_POSPAYMENT }o--o| ADEMPIERE_C_PAYMENT : "C_PAYMENT_ID"
  ADEMPIERE_C_POSPAYMENT }o--|| ADEMPIERE_C_POSTENDERTYPE : "C_POSTENDERTYPE_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_ORDER : "REF_ORDER_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_PAYMENT : "C_PAYMENT_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_ORDER : "LINK_ORDER_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_ORDER : "QUOTATIONORDER_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_C_POSTENDERTYPE : "C_POSTENDERTYPE_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_C_PAYMENT : "REF_PAYMENT_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_C_PAYMENT : "REVERSAL_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_POSPAYMENT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_POSPAYMENT](../../target/silver/tables/adempiere__c_pospayment.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `ACCOUNTNO` | `ADEMPIERE__C_POSPAYMENT.ACCOUNTNO` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_POSPAYMENT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_POSPAYMENT.AD_ORG_ID` |  |  |
| `A_NAME` | `ADEMPIERE__C_POSPAYMENT.A_NAME` |  |  |
| `CHECKNO` | `ADEMPIERE__C_POSPAYMENT.CHECKNO` |  |  |
| `CHECKSTATUS` | `ADEMPIERE__C_POSPAYMENT.CHECKSTATUS` |  |  |
| `C_ORDER_ID` | `ADEMPIERE__C_POSPAYMENT.C_ORDER_ID` |  |  |
| `C_PAYMENT_ID` | `ADEMPIERE__C_POSPAYMENT.C_PAYMENT_ID` |  |  |
| `C_POSPAYMENT_ID` | `ADEMPIERE__C_POSPAYMENT.C_POSPAYMENT_ID` |  |  |
| `C_POSPAYMENT_UU` | `ADEMPIERE__C_POSPAYMENT.C_POSPAYMENT_UU` |  |  |
| `C_POSTENDERTYPE_ID` | `ADEMPIERE__C_POSPAYMENT.C_POSTENDERTYPE_ID` |  |  |
| `CREATED` | `ADEMPIERE__C_POSPAYMENT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_POSPAYMENT.CREATEDBY` |  |  |
| `CREDITCARDNUMBER` | `ADEMPIERE__C_POSPAYMENT.CREDITCARDNUMBER` |  |  |
| `CREDITCARDTYPE` | `ADEMPIERE__C_POSPAYMENT.CREDITCARDTYPE` |  |  |
| `DATEPROMISED` | `ADEMPIERE__C_POSPAYMENT.DATEPROMISED` |  |  |
| `DEPOSITGROUP` | `ADEMPIERE__C_POSPAYMENT.DEPOSITGROUP` |  |  |
| `HELP` | `ADEMPIERE__C_POSPAYMENT.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_POSPAYMENT.ISACTIVE` |  |  |
| `ISPOSTDATED` | `ADEMPIERE__C_POSPAYMENT.ISPOSTDATED` |  |  |
| `MICR` | `ADEMPIERE__C_POSPAYMENT.MICR` |  |  |
| `PAYAMT` | `ADEMPIERE__C_POSPAYMENT.PAYAMT` |  |  |
| `PROCESSED` | `ADEMPIERE__C_POSPAYMENT.PROCESSED` |  |  |
| `ROUTINGNO` | `ADEMPIERE__C_POSPAYMENT.ROUTINGNO` |  |  |
| `TENDERTYPE` | `ADEMPIERE__C_POSPAYMENT.TENDERTYPE` |  |  |
| `UPDATED` | `ADEMPIERE__C_POSPAYMENT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_POSPAYMENT.UPDATEDBY` |  |  |
| `VOICEAUTHCODE` | `ADEMPIERE__C_POSPAYMENT.VOICEAUTHCODE` |  |  |
| `IBAN` | `ADEMPIERE__C_POSPAYMENT.IBAN` |  |  |
| `SWIFTCODE` | `ADEMPIERE__C_POSPAYMENT.SWIFTCODE` |  |  |
