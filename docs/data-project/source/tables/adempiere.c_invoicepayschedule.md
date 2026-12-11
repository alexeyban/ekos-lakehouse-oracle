---
title: "ADEMPIERE.C_INVOICEPAYSCHEDULE"
order: 539
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a6c23a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_INVOICEPAYSCHEDULE

<!-- ekos:manual id="source-adempiere.c_invoicepayschedule" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_INVOICEPAYSCHEDULE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `C_INVOICE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_INVOICE.C_INVOICE_ID](../../source/tables/adempiere.c_invoice.md) |  |  |  |
| 10 | `C_PAYSCHEDULE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_PAYSCHEDULE.C_PAYSCHEDULE_ID](../../source/tables/adempiere.c_payschedule.md) |  |  |  |
| 11 | `DUEDATE` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 12 | `DUEAMT` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 13 | `DISCOUNTDATE` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 14 | `DISCOUNTAMT` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 15 | `ISVALID` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 17 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 18 | `C_INVOICEPAYSCHEDULE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_INVOICE](../../source/tables/adempiere.c_invoice.md) | C_INVOICE_ID → C_INVOICE_ID | CINVOICE_CINVOICEPAYSCHED |
| → references | [ADEMPIERE.C_PAYSCHEDULE](../../source/tables/adempiere.c_payschedule.md) | C_PAYSCHEDULE_ID → C_PAYSCHEDULE_ID | CPAYSCHEDULE_CINVOICEPAYSCHED |
| ← referenced by | [ADEMPIERE.C_DUNNINGRUNLINE](../../source/tables/adempiere.c_dunningrunline.md) | C_INVOICEPAYSCHEDULE_ID → C_INVOICEPAYSCHEDULE_ID | CINVOICEPAYSCHEDULE_CDUNNINGRU |

```mermaid
erDiagram
  ADEMPIERE_C_INVOICEPAYSCHEDULE {
    NUMBER C_INVOICEPAYSCHEDULE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER C_INVOICE_ID FK
    NUMBER C_PAYSCHEDULE_ID FK
    DATE DUEDATE
    NUMBER DUEAMT
    DATE DISCOUNTDATE
    NUMBER DISCOUNTAMT
    CHAR ISVALID
    CHAR PROCESSING
    CHAR PROCESSED
    VARCHAR2 C_INVOICEPAYSCHEDULE_UU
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
  ADEMPIERE_C_PAYSCHEDULE {
    NUMBER C_PAYSCHEDULE_ID PK
    NUMBER C_PAYMENTTERM_ID FK
  }
  ADEMPIERE_C_DUNNINGRUNLINE {
    NUMBER C_DUNNINGRUNLINE_ID PK
    NUMBER C_DUNNINGRUNENTRY_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER C_PAYMENT_ID FK
    NUMBER C_INVOICEPAYSCHEDULE_ID FK
  }
  ADEMPIERE_C_INVOICEPAYSCHEDULE }o--|| ADEMPIERE_C_INVOICE : "C_INVOICE_ID"
  ADEMPIERE_C_INVOICEPAYSCHEDULE }o--o| ADEMPIERE_C_PAYSCHEDULE : "C_PAYSCHEDULE_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_C_INVOICE : "REF_INVOICE_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_C_INVOICE : "RELATEDINVOICE_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_C_INVOICE : "REVERSAL_ID"
  ADEMPIERE_C_DUNNINGRUNLINE }o--o| ADEMPIERE_C_INVOICEPAYSCHEDULE : "C_INVOICEPAYSCHEDULE_ID"
  ADEMPIERE_C_DUNNINGRUNLINE }o--o| ADEMPIERE_C_INVOICE : "C_INVOICE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_INVOICEPAYSCHEDULE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_app, deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_INVOICEPAYSCHEDULE](../../target/silver/tables/adempiere__c_invoicepayschedule.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_INVOICEPAYSCHEDULE_ID` | `ADEMPIERE__C_INVOICEPAYSCHEDULE.C_INVOICEPAYSCHEDULE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_INVOICEPAYSCHEDULE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_INVOICEPAYSCHEDULE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_INVOICEPAYSCHEDULE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_INVOICEPAYSCHEDULE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_INVOICEPAYSCHEDULE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_INVOICEPAYSCHEDULE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_INVOICEPAYSCHEDULE.UPDATEDBY` |  |  |
| `C_INVOICE_ID` | `ADEMPIERE__C_INVOICEPAYSCHEDULE.C_INVOICE_ID` |  |  |
| `C_PAYSCHEDULE_ID` | `ADEMPIERE__C_INVOICEPAYSCHEDULE.C_PAYSCHEDULE_ID` |  |  |
| `DUEDATE` | `ADEMPIERE__C_INVOICEPAYSCHEDULE.DUEDATE` |  |  |
| `DUEAMT` | `ADEMPIERE__C_INVOICEPAYSCHEDULE.DUEAMT` |  |  |
| `DISCOUNTDATE` | `ADEMPIERE__C_INVOICEPAYSCHEDULE.DISCOUNTDATE` |  |  |
| `DISCOUNTAMT` | `ADEMPIERE__C_INVOICEPAYSCHEDULE.DISCOUNTAMT` |  |  |
| `ISVALID` | `ADEMPIERE__C_INVOICEPAYSCHEDULE.ISVALID` |  |  |
| `PROCESSING` | `ADEMPIERE__C_INVOICEPAYSCHEDULE.PROCESSING` |  |  |
| `PROCESSED` | `ADEMPIERE__C_INVOICEPAYSCHEDULE.PROCESSED` |  |  |
| `C_INVOICEPAYSCHEDULE_UU` | `ADEMPIERE__C_INVOICEPAYSCHEDULE.C_INVOICEPAYSCHEDULE_UU` |  |  |
