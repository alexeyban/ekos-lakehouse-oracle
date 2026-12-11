---
title: "ADEMPIERE.C_SUBSCRIPTION"
order: 613
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.3dbd5a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_SUBSCRIPTION

<!-- ekos:manual id="source-adempiere.c_subscription" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_SUBSCRIPTION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `C_BPARTNER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_BPARTNER.C_BPARTNER_ID](../../source/tables/adempiere.c_bpartner.md) |  |  |  |
| 11 | `M_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 12 | `C_SUBSCRIPTIONTYPE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_SUBSCRIPTIONTYPE.C_SUBSCRIPTIONTYPE_ID](../../source/tables/adempiere.c_subscriptiontype.md) |  |  |  |
| 13 | `STARTDATE` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 14 | `PAIDUNTILDATE` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 15 | `ISDUE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `RENEWALDATE` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 17 | `C_SUBSCRIPTION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CSUBSCRIPTION |
| → references | [ADEMPIERE.C_SUBSCRIPTIONTYPE](../../source/tables/adempiere.c_subscriptiontype.md) | C_SUBSCRIPTIONTYPE_ID → C_SUBSCRIPTIONTYPE_ID | CSUBSCRTYPE_CSUBSCRIPTION |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_CSUBSCRIPTION |
| ← referenced by | [ADEMPIERE.C_SUBSCRIPTION_DELIVERY](../../source/tables/adempiere.c_subscription_delivery.md) | C_SUBSCRIPTION_ID → C_SUBSCRIPTION_ID | CSUBCRIPTION_CSUBSCRDELIVERY |

```mermaid
erDiagram
  ADEMPIERE_C_SUBSCRIPTION {
    NUMBER C_SUBSCRIPTION_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_SUBSCRIPTIONTYPE_ID FK
    DATE STARTDATE
    DATE PAIDUNTILDATE
    CHAR ISDUE
    DATE RENEWALDATE
    VARCHAR2 C_SUBSCRIPTION_UU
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
  ADEMPIERE_C_SUBSCRIPTIONTYPE {
    NUMBER C_SUBSCRIPTIONTYPE_ID PK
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
  ADEMPIERE_C_SUBSCRIPTION_DELIVERY {
    NUMBER C_SUBSCRIPTION_DELIVERY_ID PK
    NUMBER C_SUBSCRIPTION_ID FK
  }
  ADEMPIERE_C_SUBSCRIPTION }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_SUBSCRIPTION }o--|| ADEMPIERE_C_SUBSCRIPTIONTYPE : "C_SUBSCRIPTIONTYPE_ID"
  ADEMPIERE_C_SUBSCRIPTION }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_BPARTNER : "BPARTNER_PARENT_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_C_SUBSCRIPTIONTYPE : "C_SUBSCRIPTIONTYPE_ID"
  ADEMPIERE_C_SUBSCRIPTION_DELIVERY }o--|| ADEMPIERE_C_SUBSCRIPTION : "C_SUBSCRIPTION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_SUBSCRIPTION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_SUBSCRIPTION](../../target/silver/tables/adempiere__c_subscription.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_SUBSCRIPTION_ID` | `ADEMPIERE__C_SUBSCRIPTION.C_SUBSCRIPTION_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_SUBSCRIPTION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_SUBSCRIPTION.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_SUBSCRIPTION.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_SUBSCRIPTION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_SUBSCRIPTION.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_SUBSCRIPTION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_SUBSCRIPTION.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_SUBSCRIPTION.NAME` |  |  |
| `C_BPARTNER_ID` | `ADEMPIERE__C_SUBSCRIPTION.C_BPARTNER_ID` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__C_SUBSCRIPTION.M_PRODUCT_ID` |  |  |
| `C_SUBSCRIPTIONTYPE_ID` | `ADEMPIERE__C_SUBSCRIPTION.C_SUBSCRIPTIONTYPE_ID` |  |  |
| `STARTDATE` | `ADEMPIERE__C_SUBSCRIPTION.STARTDATE` |  |  |
| `PAIDUNTILDATE` | `ADEMPIERE__C_SUBSCRIPTION.PAIDUNTILDATE` |  |  |
| `ISDUE` | `ADEMPIERE__C_SUBSCRIPTION.ISDUE` |  |  |
| `RENEWALDATE` | `ADEMPIERE__C_SUBSCRIPTION.RENEWALDATE` |  |  |
| `C_SUBSCRIPTION_UU` | `ADEMPIERE__C_SUBSCRIPTION.C_SUBSCRIPTION_UU` |  |  |
