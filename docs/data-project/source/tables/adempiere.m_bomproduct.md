---
title: "ADEMPIERE.M_BOMPRODUCT"
order: 716
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.7a3fc2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_BOMPRODUCT

<!-- ekos:manual id="source-adempiere.m_bomproduct" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_BOMPRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `LINE` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 10 | `M_BOM_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_BOM.M_BOM_ID](../../source/tables/adempiere.m_bom.md) |  |  |  |
| 11 | `BOMPRODUCTTYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 12 | `ISPHANTOM` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `M_PRODUCTBOM_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 14 | `M_CHANGENOTICE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_CHANGENOTICE.M_CHANGENOTICE_ID](../../source/tables/adempiere.m_changenotice.md) |  |  |  |
| 15 | `M_ATTRIBUTESETINSTANCE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_ATTRIBUTESETINSTANCE.M_ATTRIBUTESETINSTANCE_ID](../../source/tables/adempiere.m_attributesetinstance.md) |  |  |  |
| 16 | `M_BOMALTERNATIVE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_BOMALTERNATIVE.M_BOMALTERNATIVE_ID](../../source/tables/adempiere.m_bomalternative.md) |  |  |  |
| 17 | `BOMQTY` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 18 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 19 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 20 | `M_PRODUCTOPERATION_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_PRODUCTOPERATION.M_PRODUCTOPERATION_ID](../../source/tables/adempiere.m_productoperation.md) |  |  |  |
| 21 | `SEQNO` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 22 | `LEADTIMEOFFSET` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 23 | `M_BOMPRODUCT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_ATTRIBUTESETINSTANCE](../../source/tables/adempiere.m_attributesetinstance.md) | M_ATTRIBUTESETINSTANCE_ID → M_ATTRIBUTESETINSTANCE_ID | MASI_MBOMPRODUCT |
| → references | [ADEMPIERE.M_BOMALTERNATIVE](../../source/tables/adempiere.m_bomalternative.md) | M_BOMALTERNATIVE_ID → M_BOMALTERNATIVE_ID | MBOMALTERNATIVE_MBOMPRODUCT |
| → references | [ADEMPIERE.M_BOM](../../source/tables/adempiere.m_bom.md) | M_BOM_ID → M_BOM_ID | MBOM_MBOMPRODUCT |
| → references | [ADEMPIERE.M_CHANGENOTICE](../../source/tables/adempiere.m_changenotice.md) | M_CHANGENOTICE_ID → M_CHANGENOTICE_ID | MCN_MBOMPRODUCT |
| → references | [ADEMPIERE.M_PRODUCTOPERATION](../../source/tables/adempiere.m_productoperation.md) | M_PRODUCTOPERATION_ID → M_PRODUCTOPERATION_ID | MPRODUCTOP_MBOMPRODUCT |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCTBOM_ID → M_PRODUCT_ID | MPRODUCT_MBOMPRODUCT |

```mermaid
erDiagram
  ADEMPIERE_M_BOMPRODUCT {
    NUMBER M_BOMPRODUCT_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER LINE
    NUMBER M_BOM_ID FK
    CHAR BOMPRODUCTTYPE
    CHAR ISPHANTOM
    NUMBER M_PRODUCTBOM_ID FK
    NUMBER M_CHANGENOTICE_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_BOMALTERNATIVE_ID FK
    NUMBER BOMQTY
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    NUMBER M_PRODUCTOPERATION_ID FK
    NUMBER SEQNO
    NUMBER LEADTIMEOFFSET
    VARCHAR2 M_BOMPRODUCT_UU
  }
  ADEMPIERE_M_ATTRIBUTESETINSTANCE {
    NUMBER M_ATTRIBUTESETINSTANCE_ID PK
    NUMBER M_ATTRIBUTESET_ID FK
    NUMBER M_LOT_ID FK
  }
  ADEMPIERE_M_BOMALTERNATIVE {
    NUMBER M_BOMALTERNATIVE_ID PK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_M_BOM {
    NUMBER M_BOM_ID PK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_CHANGENOTICE_ID FK
  }
  ADEMPIERE_M_CHANGENOTICE {
    NUMBER M_CHANGENOTICE_ID PK
  }
  ADEMPIERE_M_PRODUCTOPERATION {
    NUMBER M_PRODUCTOPERATION_ID PK
    NUMBER M_PRODUCT_ID FK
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
  ADEMPIERE_M_BOMPRODUCT }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_M_BOMPRODUCT }o--o| ADEMPIERE_M_BOMALTERNATIVE : "M_BOMALTERNATIVE_ID"
  ADEMPIERE_M_BOMPRODUCT }o--|| ADEMPIERE_M_BOM : "M_BOM_ID"
  ADEMPIERE_M_BOMPRODUCT }o--o| ADEMPIERE_M_CHANGENOTICE : "M_CHANGENOTICE_ID"
  ADEMPIERE_M_BOMPRODUCT }o--o| ADEMPIERE_M_PRODUCTOPERATION : "M_PRODUCTOPERATION_ID"
  ADEMPIERE_M_BOMPRODUCT }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCTBOM_ID"
  ADEMPIERE_M_BOMALTERNATIVE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_BOM }o--o| ADEMPIERE_M_CHANGENOTICE : "M_CHANGENOTICE_ID"
  ADEMPIERE_M_BOM }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_PRODUCTOPERATION }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_BOMPRODUCT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_BOMPRODUCT](../../target/silver/tables/adempiere__m_bomproduct.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_BOMPRODUCT_ID` | `ADEMPIERE__M_BOMPRODUCT.M_BOMPRODUCT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_BOMPRODUCT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_BOMPRODUCT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_BOMPRODUCT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_BOMPRODUCT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_BOMPRODUCT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_BOMPRODUCT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_BOMPRODUCT.UPDATEDBY` |  |  |
| `LINE` | `ADEMPIERE__M_BOMPRODUCT.LINE` |  |  |
| `M_BOM_ID` | `ADEMPIERE__M_BOMPRODUCT.M_BOM_ID` |  |  |
| `BOMPRODUCTTYPE` | `ADEMPIERE__M_BOMPRODUCT.BOMPRODUCTTYPE` |  |  |
| `ISPHANTOM` | `ADEMPIERE__M_BOMPRODUCT.ISPHANTOM` |  |  |
| `M_PRODUCTBOM_ID` | `ADEMPIERE__M_BOMPRODUCT.M_PRODUCTBOM_ID` |  |  |
| `M_CHANGENOTICE_ID` | `ADEMPIERE__M_BOMPRODUCT.M_CHANGENOTICE_ID` |  |  |
| `M_ATTRIBUTESETINSTANCE_ID` | `ADEMPIERE__M_BOMPRODUCT.M_ATTRIBUTESETINSTANCE_ID` |  |  |
| `M_BOMALTERNATIVE_ID` | `ADEMPIERE__M_BOMPRODUCT.M_BOMALTERNATIVE_ID` |  |  |
| `BOMQTY` | `ADEMPIERE__M_BOMPRODUCT.BOMQTY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_BOMPRODUCT.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__M_BOMPRODUCT.HELP` |  |  |
| `M_PRODUCTOPERATION_ID` | `ADEMPIERE__M_BOMPRODUCT.M_PRODUCTOPERATION_ID` |  |  |
| `SEQNO` | `ADEMPIERE__M_BOMPRODUCT.SEQNO` |  |  |
| `LEADTIMEOFFSET` | `ADEMPIERE__M_BOMPRODUCT.LEADTIMEOFFSET` |  |  |
| `M_BOMPRODUCT_UU` | `ADEMPIERE__M_BOMPRODUCT.M_BOMPRODUCT_UU` |  |  |
