---
title: "ADEMPIERE.C_RFQLINE"
order: 598
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6fbdb4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_RFQLINE

<!-- ekos:manual id="source-adempiere.c_rfqline" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_RFQLINE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `C_RFQ_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_RFQ.C_RFQ_ID](../../source/tables/adempiere.c_rfq.md) |  |  |  |
| 10 | `LINE` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `M_PRODUCT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 12 | `M_ATTRIBUTESETINSTANCE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.M_ATTRIBUTESETINSTANCE.M_ATTRIBUTESETINSTANCE_ID](../../source/tables/adempiere.m_attributesetinstance.md) |  |  |  |
| 13 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 14 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 15 | `DELIVERYDAYS` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 16 | `DATEWORKCOMPLETE` | `DATE` | null |  |  |  |  |  |  |
| 17 | `DATEWORKSTART` | `DATE` | null |  |  |  |  |  |  |
| 18 | `C_RFQLINE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_RFQ](../../source/tables/adempiere.c_rfq.md) | C_RFQ_ID → C_RFQ_ID | CRFQ_CRFQLINE |
| → references | [ADEMPIERE.M_ATTRIBUTESETINSTANCE](../../source/tables/adempiere.m_attributesetinstance.md) | M_ATTRIBUTESETINSTANCE_ID → M_ATTRIBUTESETINSTANCE_ID | MASETINSTANCE_CRFQLINE |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_CRFQLINE |
| ← referenced by | [ADEMPIERE.C_RFQLINEQTY](../../source/tables/adempiere.c_rfqlineqty.md) | C_RFQLINE_ID → C_RFQLINE_ID | CRFQLINE_CRFQLINEQTY |
| ← referenced by | [ADEMPIERE.C_RFQRESPONSELINE](../../source/tables/adempiere.c_rfqresponseline.md) | C_RFQLINE_ID → C_RFQLINE_ID | CRFQLINE_CRFQRESPONSELINE |

```mermaid
erDiagram
  ADEMPIERE_C_RFQLINE {
    NUMBER C_RFQLINE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER C_RFQ_ID FK
    NUMBER LINE
    NUMBER M_PRODUCT_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    NUMBER DELIVERYDAYS
    DATE DATEWORKCOMPLETE
    DATE DATEWORKSTART
    VARCHAR2 C_RFQLINE_UU
  }
  ADEMPIERE_C_RFQ {
    NUMBER C_RFQ_ID PK
    NUMBER C_RFQ_TOPIC_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER AD_USER_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_ORDER_ID FK
  }
  ADEMPIERE_M_ATTRIBUTESETINSTANCE {
    NUMBER M_ATTRIBUTESETINSTANCE_ID PK
    NUMBER M_ATTRIBUTESET_ID FK
    NUMBER M_LOT_ID FK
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
  ADEMPIERE_C_RFQLINEQTY {
    NUMBER C_RFQLINEQTY_ID PK
    NUMBER C_RFQLINE_ID FK
    NUMBER C_UOM_ID FK
  }
  ADEMPIERE_C_RFQRESPONSELINE {
    NUMBER C_RFQRESPONSELINE_ID PK
    NUMBER C_RFQLINE_ID FK
    NUMBER C_RFQRESPONSE_ID FK
  }
  ADEMPIERE_C_RFQLINE }o--|| ADEMPIERE_C_RFQ : "C_RFQ_ID"
  ADEMPIERE_C_RFQLINE }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_C_RFQLINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_C_RFQLINEQTY }o--|| ADEMPIERE_C_RFQLINE : "C_RFQLINE_ID"
  ADEMPIERE_C_RFQRESPONSELINE }o--|| ADEMPIERE_C_RFQLINE : "C_RFQLINE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_RFQLINE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_RFQLINE](../../target/silver/tables/adempiere__c_rfqline.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_RFQLINE_ID` | `ADEMPIERE__C_RFQLINE.C_RFQLINE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_RFQLINE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_RFQLINE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_RFQLINE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_RFQLINE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_RFQLINE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_RFQLINE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_RFQLINE.UPDATEDBY` |  |  |
| `C_RFQ_ID` | `ADEMPIERE__C_RFQLINE.C_RFQ_ID` |  |  |
| `LINE` | `ADEMPIERE__C_RFQLINE.LINE` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__C_RFQLINE.M_PRODUCT_ID` |  |  |
| `M_ATTRIBUTESETINSTANCE_ID` | `ADEMPIERE__C_RFQLINE.M_ATTRIBUTESETINSTANCE_ID` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_RFQLINE.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__C_RFQLINE.HELP` |  |  |
| `DELIVERYDAYS` | `ADEMPIERE__C_RFQLINE.DELIVERYDAYS` |  |  |
| `DATEWORKCOMPLETE` | `ADEMPIERE__C_RFQLINE.DATEWORKCOMPLETE` |  |  |
| `DATEWORKSTART` | `ADEMPIERE__C_RFQLINE.DATEWORKSTART` |  |  |
| `C_RFQLINE_UU` | `ADEMPIERE__C_RFQLINE.C_RFQLINE_UU` |  |  |
