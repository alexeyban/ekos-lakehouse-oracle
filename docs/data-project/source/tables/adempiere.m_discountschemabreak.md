---
title: "ADEMPIERE.M_DISCOUNTSCHEMABREAK"
order: 731
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.794376
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_DISCOUNTSCHEMABREAK

<!-- ekos:manual id="source-adempiere.m_discountschemabreak" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_DISCOUNTSCHEMABREAK_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `M_DISCOUNTSCHEMA_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_DISCOUNTSCHEMA.M_DISCOUNTSCHEMA_ID](../../source/tables/adempiere.m_discountschema.md) |  |  |  |
| 10 | `SEQNO` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `BREAKVALUE` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 12 | `BREAKDISCOUNT` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 13 | `M_PRODUCT_CATEGORY_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_PRODUCT_CATEGORY.M_PRODUCT_CATEGORY_ID](../../source/tables/adempiere.m_product_category.md) |  |  |  |
| 14 | `M_PRODUCT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 15 | `ISBPARTNERFLATDISCOUNT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `M_DISCOUNTSCHEMABREAK_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 17 | `FIXEDPRICE` | `NUMBER` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_DISCOUNTSCHEMA](../../source/tables/adempiere.m_discountschema.md) | M_DISCOUNTSCHEMA_ID → M_DISCOUNTSCHEMA_ID | MDISCOUNTS_MDSBREAK |
| → references | [ADEMPIERE.M_PRODUCT_CATEGORY](../../source/tables/adempiere.m_product_category.md) | M_PRODUCT_CATEGORY_ID → M_PRODUCT_CATEGORY_ID | MPRODCATEGORY_MDISCOUNTSBREAK |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MDISCOUNTSBREAK |

```mermaid
erDiagram
  ADEMPIERE_M_DISCOUNTSCHEMABREAK {
    NUMBER M_DISCOUNTSCHEMABREAK_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER M_DISCOUNTSCHEMA_ID FK
    NUMBER SEQNO
    NUMBER BREAKVALUE
    NUMBER BREAKDISCOUNT
    NUMBER M_PRODUCT_CATEGORY_ID FK
    NUMBER M_PRODUCT_ID FK
    CHAR ISBPARTNERFLATDISCOUNT
    VARCHAR2 M_DISCOUNTSCHEMABREAK_UU
    NUMBER FIXEDPRICE
  }
  ADEMPIERE_M_DISCOUNTSCHEMA {
    NUMBER M_DISCOUNTSCHEMA_ID PK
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
  ADEMPIERE_M_DISCOUNTSCHEMABREAK }o--|| ADEMPIERE_M_DISCOUNTSCHEMA : "M_DISCOUNTSCHEMA_ID"
  ADEMPIERE_M_DISCOUNTSCHEMABREAK }o--o| ADEMPIERE_M_PRODUCT_CATEGORY : "M_PRODUCT_CATEGORY_ID"
  ADEMPIERE_M_DISCOUNTSCHEMABREAK }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_PRODUCT_CATEGORY }o--o| ADEMPIERE_M_PRODUCT_CATEGORY : "M_PRODUCT_CATEGORY_PARENT_ID"
  ADEMPIERE_M_PRODUCT }o--|| ADEMPIERE_M_PRODUCT_CATEGORY : "M_PRODUCT_CATEGORY_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_DISCOUNTSCHEMABREAK` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_DISCOUNTSCHEMABREAK](../../target/silver/tables/adempiere__m_discountschemabreak.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_DISCOUNTSCHEMABREAK_ID` | `ADEMPIERE__M_DISCOUNTSCHEMABREAK.M_DISCOUNTSCHEMABREAK_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_DISCOUNTSCHEMABREAK.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_DISCOUNTSCHEMABREAK.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_DISCOUNTSCHEMABREAK.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_DISCOUNTSCHEMABREAK.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_DISCOUNTSCHEMABREAK.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_DISCOUNTSCHEMABREAK.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_DISCOUNTSCHEMABREAK.UPDATEDBY` |  |  |
| `M_DISCOUNTSCHEMA_ID` | `ADEMPIERE__M_DISCOUNTSCHEMABREAK.M_DISCOUNTSCHEMA_ID` |  |  |
| `SEQNO` | `ADEMPIERE__M_DISCOUNTSCHEMABREAK.SEQNO` |  |  |
| `BREAKVALUE` | `ADEMPIERE__M_DISCOUNTSCHEMABREAK.BREAKVALUE` |  |  |
| `BREAKDISCOUNT` | `ADEMPIERE__M_DISCOUNTSCHEMABREAK.BREAKDISCOUNT` |  |  |
| `M_PRODUCT_CATEGORY_ID` | `ADEMPIERE__M_DISCOUNTSCHEMABREAK.M_PRODUCT_CATEGORY_ID` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__M_DISCOUNTSCHEMABREAK.M_PRODUCT_ID` |  |  |
| `ISBPARTNERFLATDISCOUNT` | `ADEMPIERE__M_DISCOUNTSCHEMABREAK.ISBPARTNERFLATDISCOUNT` |  |  |
| `M_DISCOUNTSCHEMABREAK_UU` | `ADEMPIERE__M_DISCOUNTSCHEMABREAK.M_DISCOUNTSCHEMABREAK_UU` |  |  |
| `FIXEDPRICE` | `ADEMPIERE__M_DISCOUNTSCHEMABREAK.FIXEDPRICE` |  |  |
