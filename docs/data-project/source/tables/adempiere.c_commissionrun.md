---
title: "ADEMPIERE.C_COMMISSIONRUN"
order: 502
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.c13167
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_COMMISSIONRUN

<!-- ekos:manual id="source-adempiere.c_commissionrun" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_COMMISSIONRUN_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `DOCUMENTNO` | `VARCHAR2(30 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `C_COMMISSION_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_COMMISSION.C_COMMISSION_ID](../../source/tables/adempiere.c_commission.md) |  |  |  |
| 12 | `STARTDATE` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 13 | `GRANDTOTAL` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 14 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 15 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `C_COMMISSIONRUN_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 17 | `C_INVOICE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.C_INVOICE.C_INVOICE_ID](../../source/tables/adempiere.c_invoice.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_COMMISSION](../../source/tables/adempiere.c_commission.md) | C_COMMISSION_ID → C_COMMISSION_ID | CCOMMISSION_CCOMMISSIONRUN |
| → references | [ADEMPIERE.C_INVOICE](../../source/tables/adempiere.c_invoice.md) | C_INVOICE_ID → C_INVOICE_ID | CINVOICE_CCOMMISSIONRUN |
| ← referenced by | [ADEMPIERE.C_COMMISSIONAMT](../../source/tables/adempiere.c_commissionamt.md) | C_COMMISSIONRUN_ID → C_COMMISSIONRUN_ID | CCOMMENTRUN_CCOMMISSIONAMT |

```mermaid
erDiagram
  ADEMPIERE_C_COMMISSIONRUN {
    NUMBER C_COMMISSIONRUN_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 DOCUMENTNO
    VARCHAR2 DESCRIPTION
    NUMBER C_COMMISSION_ID FK
    DATE STARTDATE
    NUMBER GRANDTOTAL
    CHAR PROCESSING
    CHAR PROCESSED
    VARCHAR2 C_COMMISSIONRUN_UU
    NUMBER C_INVOICE_ID FK
  }
  ADEMPIERE_C_COMMISSION {
    NUMBER C_COMMISSION_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER M_PRODUCT_ID FK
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
  ADEMPIERE_C_COMMISSIONAMT {
    NUMBER C_COMMISSIONAMT_ID PK
    NUMBER C_COMMISSIONRUN_ID FK
    NUMBER C_COMMISSIONLINE_ID FK
  }
  ADEMPIERE_C_COMMISSIONRUN }o--|| ADEMPIERE_C_COMMISSION : "C_COMMISSION_ID"
  ADEMPIERE_C_COMMISSIONRUN }o--o| ADEMPIERE_C_INVOICE : "C_INVOICE_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_C_INVOICE : "REF_INVOICE_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_C_INVOICE : "RELATEDINVOICE_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_C_INVOICE : "REVERSAL_ID"
  ADEMPIERE_C_COMMISSIONAMT }o--|| ADEMPIERE_C_COMMISSIONRUN : "C_COMMISSIONRUN_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_COMMISSIONRUN` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_COMMISSIONRUN](../../target/silver/tables/adempiere__c_commissionrun.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_COMMISSIONRUN_ID` | `ADEMPIERE__C_COMMISSIONRUN.C_COMMISSIONRUN_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_COMMISSIONRUN.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_COMMISSIONRUN.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_COMMISSIONRUN.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_COMMISSIONRUN.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_COMMISSIONRUN.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_COMMISSIONRUN.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_COMMISSIONRUN.UPDATEDBY` |  |  |
| `DOCUMENTNO` | `ADEMPIERE__C_COMMISSIONRUN.DOCUMENTNO` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_COMMISSIONRUN.DESCRIPTION` |  |  |
| `C_COMMISSION_ID` | `ADEMPIERE__C_COMMISSIONRUN.C_COMMISSION_ID` |  |  |
| `STARTDATE` | `ADEMPIERE__C_COMMISSIONRUN.STARTDATE` |  |  |
| `GRANDTOTAL` | `ADEMPIERE__C_COMMISSIONRUN.GRANDTOTAL` |  |  |
| `PROCESSING` | `ADEMPIERE__C_COMMISSIONRUN.PROCESSING` |  |  |
| `PROCESSED` | `ADEMPIERE__C_COMMISSIONRUN.PROCESSED` |  |  |
| `C_COMMISSIONRUN_UU` | `ADEMPIERE__C_COMMISSIONRUN.C_COMMISSIONRUN_UU` |  |  |
| `C_INVOICE_ID` | `ADEMPIERE__C_COMMISSIONRUN.C_INVOICE_ID` |  |  |
