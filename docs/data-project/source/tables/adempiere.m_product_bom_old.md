---
title: "ADEMPIERE.M_PRODUCT_BOM_OLD"
order: 783
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.43db46
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_PRODUCT_BOM_OLD

<!-- ekos:manual id="source-adempiere.m_product_bom_old" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_PRODUCT_BOM_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `LINE` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `M_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 11 | `M_PRODUCTBOM_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 12 | `BOMQTY` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 13 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 14 | `BOMTYPE` | `CHAR(1)` | null |  |  |  |  |  |  |
| 15 | `M_PRODUCT_BOM_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCTBOM_ID → M_PRODUCT_ID | MPRODUCT_BOMPRODUCT |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MPRODUCTBOM |

```mermaid
erDiagram
  ADEMPIERE_M_PRODUCT_BOM_OLD {
    NUMBER M_PRODUCT_BOM_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER LINE
    NUMBER M_PRODUCT_ID FK
    NUMBER M_PRODUCTBOM_ID FK
    NUMBER BOMQTY
    VARCHAR2 DESCRIPTION
    CHAR BOMTYPE
    VARCHAR2 M_PRODUCT_BOM_UU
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
  ADEMPIERE_M_PRODUCT_BOM_OLD }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCTBOM_ID"
  ADEMPIERE_M_PRODUCT_BOM_OLD }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_PRODUCT_BOM_OLD` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (never_deleted_in_code) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_PRODUCT_BOM_OLD](../../target/silver/tables/adempiere__m_product_bom_old.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_PRODUCT_BOM_ID` | `ADEMPIERE__M_PRODUCT_BOM_OLD.M_PRODUCT_BOM_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_PRODUCT_BOM_OLD.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_PRODUCT_BOM_OLD.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_PRODUCT_BOM_OLD.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_PRODUCT_BOM_OLD.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_PRODUCT_BOM_OLD.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_PRODUCT_BOM_OLD.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_PRODUCT_BOM_OLD.UPDATEDBY` |  |  |
| `LINE` | `ADEMPIERE__M_PRODUCT_BOM_OLD.LINE` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__M_PRODUCT_BOM_OLD.M_PRODUCT_ID` |  |  |
| `M_PRODUCTBOM_ID` | `ADEMPIERE__M_PRODUCT_BOM_OLD.M_PRODUCTBOM_ID` |  |  |
| `BOMQTY` | `ADEMPIERE__M_PRODUCT_BOM_OLD.BOMQTY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_PRODUCT_BOM_OLD.DESCRIPTION` |  |  |
| `BOMTYPE` | `ADEMPIERE__M_PRODUCT_BOM_OLD.BOMTYPE` |  |  |
| `M_PRODUCT_BOM_UU` | `ADEMPIERE__M_PRODUCT_BOM_OLD.M_PRODUCT_BOM_UU` |  |  |
