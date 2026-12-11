---
title: "ADEMPIERE.C_COMMISSION"
order: 498
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e14289
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_COMMISSION

<!-- ekos:manual id="source-adempiere.c_commission" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_COMMISSION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `C_BPARTNER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_BPARTNER.C_BPARTNER_ID](../../source/tables/adempiere.c_bpartner.md) |  |  | SalesRep |
| 12 | `C_CURRENCY_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_CURRENCY.C_CURRENCY_ID](../../source/tables/adempiere.c_currency.md) |  |  |  |
| 13 | `FREQUENCYTYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  | AD_Reference_ID=225 - Weekly,Monthly,Quarterly |
| 14 | `DOCBASISTYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  | AD_Reference_ID=224 - Order, Invoice, Receipt |
| 15 | `LISTDETAILS` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `DATELASTRUN` | `DATE` | null |  |  |  |  |  |  |
| 17 | `CREATEFROM` | `CHAR(1)` | null |  |  |  |  |  |  |
| 18 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 19 | `C_CHARGE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.C_CHARGE.C_CHARGE_ID](../../source/tables/adempiere.c_charge.md) |  |  |  |
| 20 | `C_COMMISSION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 21 | `M_PRODUCT_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CCOMMISSION |
| → references | [ADEMPIERE.C_CHARGE](../../source/tables/adempiere.c_charge.md) | C_CHARGE_ID → C_CHARGE_ID | CCHARGE_CCOMMISSION |
| → references | [ADEMPIERE.C_CURRENCY](../../source/tables/adempiere.c_currency.md) | C_CURRENCY_ID → C_CURRENCY_ID | CCURRENCY_CCOMMISSION |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_CCOMMISSION |
| ← referenced by | [ADEMPIERE.C_COMMISSIONLINE](../../source/tables/adempiere.c_commissionline.md) | C_COMMISSION_ID → C_COMMISSION_ID | CCOMMISSION_CCOMMISSIONLINE |
| ← referenced by | [ADEMPIERE.C_COMMISSIONRUN](../../source/tables/adempiere.c_commissionrun.md) | C_COMMISSION_ID → C_COMMISSION_ID | CCOMMISSION_CCOMMISSIONRUN |

```mermaid
erDiagram
  ADEMPIERE_C_COMMISSION {
    NUMBER C_COMMISSION_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER C_BPARTNER_ID FK "SalesRep"
    NUMBER C_CURRENCY_ID FK
    CHAR FREQUENCYTYPE "AD_Reference_ID=225 - Weekly,Monthly,Quarterly"
    CHAR DOCBASISTYPE "AD_Reference_ID=224 - Order, Invoice, Receipt"
    CHAR LISTDETAILS
    DATE DATELASTRUN
    CHAR CREATEFROM
    CHAR PROCESSING
    NUMBER C_CHARGE_ID FK
    VARCHAR2 C_COMMISSION_UU
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_C_BPARTNER {
    NUMBER C_BPARTNER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_BP_GROUP_ID FK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER C_INVOICESCHEDULE_ID FK
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER M_DISCOUNTSCHEMA_ID FK
    NUMBER C_DUNNING_ID FK
    NUMBER PO_PRICELIST_ID FK
    NUMBER PO_DISCOUNTSCHEMA_ID FK
    NUMBER PO_PAYMENTTERM_ID FK
    NUMBER C_GREETING_ID FK
    NUMBER SALESREP_ID FK
    NUMBER BPARTNER_PARENT_ID FK
    NUMBER INVOICE_PRINTFORMAT_ID FK
    NUMBER AD_ORGBP_ID FK
    NUMBER C_TAXGROUP_ID FK
    NUMBER LOGO_ID FK
    NUMBER DEFAULT1099BOX_ID FK
  }
  ADEMPIERE_C_CHARGE {
    NUMBER C_CHARGE_ID PK
    NUMBER C_TAXCATEGORY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CHARGETYPE_ID FK
  }
  ADEMPIERE_C_CURRENCY {
    NUMBER C_CURRENCY_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_M_PRODUCT {
    NUMBER M_PRODUCT_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_UOM_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_REVENUERECOGNITION_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
    NUMBER C_TAXCATEGORY_ID FK
    NUMBER S_RESOURCE_ID FK
    NUMBER S_EXPENSETYPE_ID FK
    NUMBER R_MAILTEXT_ID FK
    NUMBER M_ATTRIBUTESET_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_FREIGHTCATEGORY_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER C_SUBSCRIPTIONTYPE_ID FK
    NUMBER M_PARTTYPE_ID FK
  }
  ADEMPIERE_C_COMMISSIONLINE {
    NUMBER C_COMMISSIONLINE_ID PK
    NUMBER C_COMMISSION_ID FK
    NUMBER ORG_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_BP_GROUP_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_SALESREGION_ID FK
  }
  ADEMPIERE_C_COMMISSIONRUN {
    NUMBER C_COMMISSIONRUN_ID PK
    NUMBER C_COMMISSION_ID FK
    NUMBER C_INVOICE_ID FK
  }
  ADEMPIERE_C_COMMISSION }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_COMMISSION }o--o| ADEMPIERE_C_CHARGE : "C_CHARGE_ID"
  ADEMPIERE_C_COMMISSION }o--|| ADEMPIERE_C_CURRENCY : "C_CURRENCY_ID"
  ADEMPIERE_C_COMMISSION }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_BPARTNER : "BPARTNER_PARENT_ID"
  ADEMPIERE_C_CHARGE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_COMMISSIONLINE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_COMMISSIONLINE }o--|| ADEMPIERE_C_COMMISSION : "C_COMMISSION_ID"
  ADEMPIERE_C_COMMISSIONLINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_COMMISSIONRUN }o--|| ADEMPIERE_C_COMMISSION : "C_COMMISSION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_COMMISSION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_COMMISSION](../../target/silver/tables/adempiere__c_commission.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_COMMISSION_ID` | `ADEMPIERE__C_COMMISSION.C_COMMISSION_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_COMMISSION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_COMMISSION.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_COMMISSION.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_COMMISSION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_COMMISSION.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_COMMISSION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_COMMISSION.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_COMMISSION.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_COMMISSION.DESCRIPTION` |  |  |
| `C_BPARTNER_ID` | `ADEMPIERE__C_COMMISSION.C_BPARTNER_ID` |  |  |
| `C_CURRENCY_ID` | `ADEMPIERE__C_COMMISSION.C_CURRENCY_ID` |  |  |
| `FREQUENCYTYPE` | `ADEMPIERE__C_COMMISSION.FREQUENCYTYPE` |  |  |
| `DOCBASISTYPE` | `ADEMPIERE__C_COMMISSION.DOCBASISTYPE` |  |  |
| `LISTDETAILS` | `ADEMPIERE__C_COMMISSION.LISTDETAILS` |  |  |
| `DATELASTRUN` | `ADEMPIERE__C_COMMISSION.DATELASTRUN` |  |  |
| `CREATEFROM` | `ADEMPIERE__C_COMMISSION.CREATEFROM` |  |  |
| `PROCESSING` | `ADEMPIERE__C_COMMISSION.PROCESSING` |  |  |
| `C_CHARGE_ID` | `ADEMPIERE__C_COMMISSION.C_CHARGE_ID` |  |  |
| `C_COMMISSION_UU` | `ADEMPIERE__C_COMMISSION.C_COMMISSION_UU` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__C_COMMISSION.M_PRODUCT_ID` |  |  |
