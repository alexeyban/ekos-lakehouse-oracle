---
title: "ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY"
order: 605
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.836009
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY

<!-- ekos:manual id="source-adempiere.c_rfq_topicsubscriberonly" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_RFQ_TOPICSUBSCRIBERONLY_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `C_RFQ_TOPICSUBSCRIBER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBER.C_RFQ_TOPICSUBSCRIBER_ID](../../source/tables/adempiere.c_rfq_topicsubscriber.md) |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `M_PRODUCT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 12 | `M_PRODUCT_CATEGORY_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_PRODUCT_CATEGORY.M_PRODUCT_CATEGORY_ID](../../source/tables/adempiere.m_product_category.md) |  |  |  |
| 13 | `C_RFQ_TOPICSUBSCRIBERONLY_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBER](../../source/tables/adempiere.c_rfq_topicsubscriber.md) | C_RFQ_TOPICSUBSCRIBER_ID → C_RFQ_TOPICSUBSCRIBER_ID | CRFQTOPICSUBSCRIBER_ONLY |
| → references | [ADEMPIERE.M_PRODUCT_CATEGORY](../../source/tables/adempiere.m_product_category.md) | M_PRODUCT_CATEGORY_ID → M_PRODUCT_CATEGORY_ID | MPRODCATEGORY_CRFQTSUBONLY |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_CRFQTSUBONLY |

```mermaid
erDiagram
  ADEMPIERE_C_RFQ_TOPICSUBSCRIBERONLY {
    NUMBER C_RFQ_TOPICSUBSCRIBERONLY_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER C_RFQ_TOPICSUBSCRIBER_ID FK
    VARCHAR2 DESCRIPTION
    NUMBER M_PRODUCT_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
    VARCHAR2 C_RFQ_TOPICSUBSCRIBERONLY_UU
  }
  ADEMPIERE_C_RFQ_TOPICSUBSCRIBER {
    NUMBER C_RFQ_TOPICSUBSCRIBER_ID PK
    NUMBER C_RFQ_TOPIC_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_M_PRODUCT_CATEGORY {
    NUMBER M_PRODUCT_CATEGORY_ID PK
    NUMBER A_ASSET_GROUP_ID FK
    NUMBER AD_PRINTCOLOR_ID FK
    NUMBER M_PRODUCT_CATEGORY_PARENT_ID FK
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
  ADEMPIERE_C_RFQ_TOPICSUBSCRIBERONLY }o--|| ADEMPIERE_C_RFQ_TOPICSUBSCRIBER : "C_RFQ_TOPICSUBSCRIBER_ID"
  ADEMPIERE_C_RFQ_TOPICSUBSCRIBERONLY }o--o| ADEMPIERE_M_PRODUCT_CATEGORY : "M_PRODUCT_CATEGORY_ID"
  ADEMPIERE_C_RFQ_TOPICSUBSCRIBERONLY }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_PRODUCT_CATEGORY }o--o| ADEMPIERE_M_PRODUCT_CATEGORY : "M_PRODUCT_CATEGORY_PARENT_ID"
  ADEMPIERE_M_PRODUCT }o--|| ADEMPIERE_M_PRODUCT_CATEGORY : "M_PRODUCT_CATEGORY_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_RFQ_TOPICSUBSCRIBERONLY](../../target/silver/tables/adempiere__c_rfq_topicsubscriberonly.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_RFQ_TOPICSUBSCRIBERONLY_ID` | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBERONLY.C_RFQ_TOPICSUBSCRIBERONLY_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBERONLY.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBERONLY.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBERONLY.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBERONLY.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBERONLY.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBERONLY.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBERONLY.UPDATEDBY` |  |  |
| `C_RFQ_TOPICSUBSCRIBER_ID` | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBERONLY.C_RFQ_TOPICSUBSCRIBER_ID` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBERONLY.DESCRIPTION` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBERONLY.M_PRODUCT_ID` |  |  |
| `M_PRODUCT_CATEGORY_ID` | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBERONLY.M_PRODUCT_CATEGORY_ID` |  |  |
| `C_RFQ_TOPICSUBSCRIBERONLY_UU` | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBERONLY.C_RFQ_TOPICSUBSCRIBERONLY_UU` |  |  |
