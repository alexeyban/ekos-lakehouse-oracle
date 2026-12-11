---
title: "ADEMPIERE.M_PROMOTIONGROUPLINE"
order: 793
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a1fd76
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_PROMOTIONGROUPLINE

<!-- ekos:manual id="source-adempiere.m_promotiongroupline" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 3 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 4 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `M_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 7 | `M_PROMOTIONGROUPLINE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 8 | `M_PROMOTIONGROUP_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PROMOTIONGROUP.M_PROMOTIONGROUP_ID](../../source/tables/adempiere.m_promotiongroup.md) |  |  |  |
| 9 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 10 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `M_PROMOTIONGROUPLINE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MPROMOTIONGROUPLINE |
| → references | [ADEMPIERE.M_PROMOTIONGROUP](../../source/tables/adempiere.m_promotiongroup.md) | M_PROMOTIONGROUP_ID → M_PROMOTIONGROUP_ID | MPROMOTIONGROUP_MPROMOTIONGROU |

```mermaid
erDiagram
  ADEMPIERE_M_PROMOTIONGROUPLINE {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    NUMBER M_PRODUCT_ID FK
    NUMBER M_PROMOTIONGROUPLINE_ID PK
    NUMBER M_PROMOTIONGROUP_ID FK
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 M_PROMOTIONGROUPLINE_UU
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
  ADEMPIERE_M_PROMOTIONGROUP {
    NUMBER M_PROMOTIONGROUP_ID PK
  }
  ADEMPIERE_M_PROMOTIONGROUPLINE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_PROMOTIONGROUPLINE }o--|| ADEMPIERE_M_PROMOTIONGROUP : "M_PROMOTIONGROUP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_PROMOTIONGROUPLINE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_PROMOTIONGROUPLINE](../../target/silver/tables/adempiere__m_promotiongroupline.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__M_PROMOTIONGROUPLINE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_PROMOTIONGROUPLINE.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__M_PROMOTIONGROUPLINE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_PROMOTIONGROUPLINE.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_PROMOTIONGROUPLINE.ISACTIVE` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__M_PROMOTIONGROUPLINE.M_PRODUCT_ID` |  |  |
| `M_PROMOTIONGROUPLINE_ID` | `ADEMPIERE__M_PROMOTIONGROUPLINE.M_PROMOTIONGROUPLINE_ID` |  |  |
| `M_PROMOTIONGROUP_ID` | `ADEMPIERE__M_PROMOTIONGROUPLINE.M_PROMOTIONGROUP_ID` |  |  |
| `UPDATED` | `ADEMPIERE__M_PROMOTIONGROUPLINE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_PROMOTIONGROUPLINE.UPDATEDBY` |  |  |
| `M_PROMOTIONGROUPLINE_UU` | `ADEMPIERE__M_PROMOTIONGROUPLINE.M_PROMOTIONGROUPLINE_UU` |  |  |
