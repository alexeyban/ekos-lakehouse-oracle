---
title: "ADEMPIERE.M_FREIGHTCATEGORY"
order: 742
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.9e4bbd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_FREIGHTCATEGORY

<!-- ekos:manual id="source-adempiere.m_freightcategory" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_FREIGHTCATEGORY_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 12 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 13 | `M_FREIGHTCATEGORY_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.C_ORDER](../../source/tables/adempiere.c_order.md) | M_FREIGHTCATEGORY_ID → M_FREIGHTCATEGORY_ID | MFREIGHTCATEGORY_ORDER |
| ← referenced by | [ADEMPIERE.M_FREIGHT](../../source/tables/adempiere.m_freight.md) | M_FREIGHTCATEGORY_ID → M_FREIGHTCATEGORY_ID | MFREIGHTCATEGORY_MFREIGHT |
| ← referenced by | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_FREIGHTCATEGORY_ID → M_FREIGHTCATEGORY_ID | MFREIGHTCATEGORY_MPRODUCT |

```mermaid
erDiagram
  ADEMPIERE_M_FREIGHTCATEGORY {
    NUMBER M_FREIGHTCATEGORY_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 VALUE
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    VARCHAR2 M_FREIGHTCATEGORY_UU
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
  ADEMPIERE_M_FREIGHT {
    NUMBER M_FREIGHT_ID PK
    NUMBER M_SHIPPER_ID FK
    NUMBER M_FREIGHTCATEGORY_ID FK
    NUMBER C_COUNTRY_ID FK
    NUMBER TO_COUNTRY_ID FK
    NUMBER C_REGION_ID FK
    NUMBER TO_REGION_ID FK
    NUMBER C_CURRENCY_ID FK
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
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_ORDER : "REF_ORDER_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_ORDER : "LINK_ORDER_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_M_FREIGHTCATEGORY : "M_FREIGHTCATEGORY_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_ORDER : "QUOTATIONORDER_ID"
  ADEMPIERE_M_FREIGHT }o--|| ADEMPIERE_M_FREIGHTCATEGORY : "M_FREIGHTCATEGORY_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_M_FREIGHTCATEGORY : "M_FREIGHTCATEGORY_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_FREIGHTCATEGORY` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_FREIGHTCATEGORY](../../target/silver/tables/adempiere__m_freightcategory.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_FREIGHTCATEGORY_ID` | `ADEMPIERE__M_FREIGHTCATEGORY.M_FREIGHTCATEGORY_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_FREIGHTCATEGORY.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_FREIGHTCATEGORY.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_FREIGHTCATEGORY.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_FREIGHTCATEGORY.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_FREIGHTCATEGORY.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_FREIGHTCATEGORY.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_FREIGHTCATEGORY.UPDATEDBY` |  |  |
| `VALUE` | `ADEMPIERE__M_FREIGHTCATEGORY.VALUE` |  |  |
| `NAME` | `ADEMPIERE__M_FREIGHTCATEGORY.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_FREIGHTCATEGORY.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__M_FREIGHTCATEGORY.HELP` |  |  |
| `M_FREIGHTCATEGORY_UU` | `ADEMPIERE__M_FREIGHTCATEGORY.M_FREIGHTCATEGORY_UU` |  |  |
