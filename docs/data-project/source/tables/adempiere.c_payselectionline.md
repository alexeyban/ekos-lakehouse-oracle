---
title: "ADEMPIERE.C_PAYSELECTIONLINE"
order: 570
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.ec4153
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_PAYSELECTIONLINE

<!-- ekos:manual id="source-adempiere.c_payselectionline" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_PAYSELECTIONLINE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `C_PAYSELECTION_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_PAYSELECTION.C_PAYSELECTION_ID](../../source/tables/adempiere.c_payselection.md) |  |  |  |
| 10 | `LINE` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 12 | `PAYMENTRULE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 13 | `ISMANUAL` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `C_INVOICE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_INVOICE.C_INVOICE_ID](../../source/tables/adempiere.c_invoice.md) |  |  |  |
| 15 | `PAYAMT` | `NUMBER` | NOT NULL | yes |  |  |  |  | Payment Amount in bank account currency |
| 16 | `DIFFERENCEAMT` | `NUMBER` | NOT NULL | yes |  |  |  |  | Amount in bank account currency between converted Invoice amount and payment amount |
| 17 | `C_PAYSELECTIONCHECK_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_PAYSELECTIONCHECK.C_PAYSELECTIONCHECK_ID](../../source/tables/adempiere.c_payselectioncheck.md) |  |  |  |
| 18 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 19 | `DISCOUNTAMT` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 20 | `OPENAMT` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 21 | `ISSOTRX` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 22 | `C_PAYSELECTIONLINE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 23 | `WRITEOFFAMT` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_INVOICE](../../source/tables/adempiere.c_invoice.md) | C_INVOICE_ID → C_INVOICE_ID | CINVOICE_CPAYSELECTLINE |
| → references | [ADEMPIERE.C_PAYSELECTIONCHECK](../../source/tables/adempiere.c_payselectioncheck.md) | C_PAYSELECTIONCHECK_ID → C_PAYSELECTIONCHECK_ID | CPAYSELCHECK_CPAYSELLINE |
| → references | [ADEMPIERE.C_PAYSELECTION](../../source/tables/adempiere.c_payselection.md) | C_PAYSELECTION_ID → C_PAYSELECTION_ID | CPAYSEL_CPAYSELLINE |

```mermaid
erDiagram
  ADEMPIERE_C_PAYSELECTIONLINE {
    NUMBER C_PAYSELECTIONLINE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER C_PAYSELECTION_ID FK
    NUMBER LINE
    VARCHAR2 DESCRIPTION
    CHAR PAYMENTRULE
    CHAR ISMANUAL
    NUMBER C_INVOICE_ID FK
    NUMBER PAYAMT "Payment Amount in bank account currency"
    NUMBER DIFFERENCEAMT "Amount in bank account currency between converted Invoice amount and payment amo"
    NUMBER C_PAYSELECTIONCHECK_ID FK
    CHAR PROCESSED
    NUMBER DISCOUNTAMT
    NUMBER OPENAMT
    CHAR ISSOTRX
    VARCHAR2 C_PAYSELECTIONLINE_UU
    NUMBER WRITEOFFAMT
  }
  ADEMPIERE_C_INVOICE {
    NUMBER C_INVOICE_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_DOCTYPETARGET_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER C_CHARGE_ID FK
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
    NUMBER REF_INVOICE_ID FK
    NUMBER M_RMA_ID FK
    NUMBER C_DUNNINGLEVEL_ID FK
    NUMBER REVERSAL_ID FK
    NUMBER C_CASHPLANLINE_ID FK
    NUMBER RELATEDINVOICE_ID FK
  }
  ADEMPIERE_C_PAYSELECTIONCHECK {
    NUMBER C_PAYSELECTIONCHECK_ID PK
    NUMBER C_PAYSELECTION_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_PAYMENT_ID FK
    NUMBER C_BP_BANKACCOUNT_ID FK
  }
  ADEMPIERE_C_PAYSELECTION {
    NUMBER C_PAYSELECTION_ID PK
    NUMBER C_BANKACCOUNT_ID FK
  }
  ADEMPIERE_C_PAYSELECTIONLINE }o--|| ADEMPIERE_C_INVOICE : "C_INVOICE_ID"
  ADEMPIERE_C_PAYSELECTIONLINE }o--o| ADEMPIERE_C_PAYSELECTIONCHECK : "C_PAYSELECTIONCHECK_ID"
  ADEMPIERE_C_PAYSELECTIONLINE }o--|| ADEMPIERE_C_PAYSELECTION : "C_PAYSELECTION_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_C_INVOICE : "REF_INVOICE_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_C_INVOICE : "RELATEDINVOICE_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_C_INVOICE : "REVERSAL_ID"
  ADEMPIERE_C_PAYSELECTIONCHECK }o--|| ADEMPIERE_C_PAYSELECTION : "C_PAYSELECTION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_PAYSELECTIONLINE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_app, deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_PAYSELECTIONLINE](../../target/silver/tables/adempiere__c_payselectionline.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_PAYSELECTIONLINE_ID` | `ADEMPIERE__C_PAYSELECTIONLINE.C_PAYSELECTIONLINE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_PAYSELECTIONLINE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_PAYSELECTIONLINE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_PAYSELECTIONLINE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_PAYSELECTIONLINE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_PAYSELECTIONLINE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_PAYSELECTIONLINE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_PAYSELECTIONLINE.UPDATEDBY` |  |  |
| `C_PAYSELECTION_ID` | `ADEMPIERE__C_PAYSELECTIONLINE.C_PAYSELECTION_ID` |  |  |
| `LINE` | `ADEMPIERE__C_PAYSELECTIONLINE.LINE` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_PAYSELECTIONLINE.DESCRIPTION` |  |  |
| `PAYMENTRULE` | `ADEMPIERE__C_PAYSELECTIONLINE.PAYMENTRULE` |  |  |
| `ISMANUAL` | `ADEMPIERE__C_PAYSELECTIONLINE.ISMANUAL` |  |  |
| `C_INVOICE_ID` | `ADEMPIERE__C_PAYSELECTIONLINE.C_INVOICE_ID` |  |  |
| `PAYAMT` | `ADEMPIERE__C_PAYSELECTIONLINE.PAYAMT` |  |  |
| `DIFFERENCEAMT` | `ADEMPIERE__C_PAYSELECTIONLINE.DIFFERENCEAMT` |  |  |
| `C_PAYSELECTIONCHECK_ID` | `ADEMPIERE__C_PAYSELECTIONLINE.C_PAYSELECTIONCHECK_ID` |  |  |
| `PROCESSED` | `ADEMPIERE__C_PAYSELECTIONLINE.PROCESSED` |  |  |
| `DISCOUNTAMT` | `ADEMPIERE__C_PAYSELECTIONLINE.DISCOUNTAMT` |  |  |
| `OPENAMT` | `ADEMPIERE__C_PAYSELECTIONLINE.OPENAMT` |  |  |
| `ISSOTRX` | `ADEMPIERE__C_PAYSELECTIONLINE.ISSOTRX` |  |  |
| `C_PAYSELECTIONLINE_UU` | `ADEMPIERE__C_PAYSELECTIONLINE.C_PAYSELECTIONLINE_UU` |  |  |
| `WRITEOFFAMT` | `ADEMPIERE__C_PAYSELECTIONLINE.WRITEOFFAMT` |  |  |
