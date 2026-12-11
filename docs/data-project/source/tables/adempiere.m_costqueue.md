---
title: "ADEMPIERE.M_COSTQUEUE"
order: 725
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.613912
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_COSTQUEUE

<!-- ekos:manual id="source-adempiere.m_costqueue" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_COSTQUEUE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `M_COSTTYPE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_COSTTYPE.M_COSTTYPE_ID](../../source/tables/adempiere.m_costtype.md) |  |  |  |
| 10 | `C_ACCTSCHEMA_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_ACCTSCHEMA.C_ACCTSCHEMA_ID](../../source/tables/adempiere.c_acctschema.md) |  |  |  |
| 11 | `M_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 12 | `M_ATTRIBUTESETINSTANCE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_ATTRIBUTESETINSTANCE.M_ATTRIBUTESETINSTANCE_ID](../../source/tables/adempiere.m_attributesetinstance.md) |  |  |  |
| 13 | `M_COSTELEMENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_COSTELEMENT.M_COSTELEMENT_ID](../../source/tables/adempiere.m_costelement.md) |  |  |  |
| 14 | `CURRENTCOSTPRICE` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 15 | `CURRENTQTY` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 16 | `M_COSTQUEUE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_ACCTSCHEMA](../../source/tables/adempiere.c_acctschema.md) | C_ACCTSCHEMA_ID → C_ACCTSCHEMA_ID | CACCTSCHEMA_MCOSTQUEUE |
| → references | [ADEMPIERE.M_ATTRIBUTESETINSTANCE](../../source/tables/adempiere.m_attributesetinstance.md) | M_ATTRIBUTESETINSTANCE_ID → M_ATTRIBUTESETINSTANCE_ID | MASI_MCOSTQUEUE |
| → references | [ADEMPIERE.M_COSTELEMENT](../../source/tables/adempiere.m_costelement.md) | M_COSTELEMENT_ID → M_COSTELEMENT_ID | MCOSTELEMENT_MCOSTQUEUE |
| → references | [ADEMPIERE.M_COSTTYPE](../../source/tables/adempiere.m_costtype.md) | M_COSTTYPE_ID → M_COSTTYPE_ID | MCOSTTYPE_MCOSTQUEUE |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MCOSTQUEUE |

```mermaid
erDiagram
  ADEMPIERE_M_COSTQUEUE {
    NUMBER M_COSTQUEUE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER M_COSTTYPE_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_COSTELEMENT_ID FK
    NUMBER CURRENTCOSTPRICE
    NUMBER CURRENTQTY
    VARCHAR2 M_COSTQUEUE_UU
  }
  ADEMPIERE_C_ACCTSCHEMA {
    NUMBER C_ACCTSCHEMA_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_PERIOD_ID FK
    NUMBER M_COSTTYPE_ID FK
    NUMBER AD_ORGONLY_ID FK
  }
  ADEMPIERE_M_ATTRIBUTESETINSTANCE {
    NUMBER M_ATTRIBUTESETINSTANCE_ID PK
    NUMBER M_ATTRIBUTESET_ID FK
    NUMBER M_LOT_ID FK
  }
  ADEMPIERE_M_COSTELEMENT {
    NUMBER M_COSTELEMENT_ID PK
  }
  ADEMPIERE_M_COSTTYPE {
    NUMBER M_COSTTYPE_ID PK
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
  ADEMPIERE_M_COSTQUEUE }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_M_COSTQUEUE }o--|| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_M_COSTQUEUE }o--|| ADEMPIERE_M_COSTELEMENT : "M_COSTELEMENT_ID"
  ADEMPIERE_M_COSTQUEUE }o--|| ADEMPIERE_M_COSTTYPE : "M_COSTTYPE_ID"
  ADEMPIERE_M_COSTQUEUE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_ACCTSCHEMA }o--o| ADEMPIERE_M_COSTTYPE : "M_COSTTYPE_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_COSTQUEUE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_COSTQUEUE](../../target/silver/tables/adempiere__m_costqueue.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_COSTQUEUE_ID` | `ADEMPIERE__M_COSTQUEUE.M_COSTQUEUE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_COSTQUEUE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_COSTQUEUE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_COSTQUEUE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_COSTQUEUE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_COSTQUEUE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_COSTQUEUE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_COSTQUEUE.UPDATEDBY` |  |  |
| `M_COSTTYPE_ID` | `ADEMPIERE__M_COSTQUEUE.M_COSTTYPE_ID` |  |  |
| `C_ACCTSCHEMA_ID` | `ADEMPIERE__M_COSTQUEUE.C_ACCTSCHEMA_ID` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__M_COSTQUEUE.M_PRODUCT_ID` |  |  |
| `M_ATTRIBUTESETINSTANCE_ID` | `ADEMPIERE__M_COSTQUEUE.M_ATTRIBUTESETINSTANCE_ID` |  |  |
| `M_COSTELEMENT_ID` | `ADEMPIERE__M_COSTQUEUE.M_COSTELEMENT_ID` |  |  |
| `CURRENTCOSTPRICE` | `ADEMPIERE__M_COSTQUEUE.CURRENTCOSTPRICE` |  |  |
| `CURRENTQTY` | `ADEMPIERE__M_COSTQUEUE.CURRENTQTY` |  |  |
| `M_COSTQUEUE_UU` | `ADEMPIERE__M_COSTQUEUE.M_COSTQUEUE_UU` |  |  |
