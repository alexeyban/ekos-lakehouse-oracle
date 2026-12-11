---
title: "ADEMPIERE.M_PRODUCTOPERATION"
order: 779
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.9db5ca
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_PRODUCTOPERATION

<!-- ekos:manual id="source-adempiere.m_productoperation" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_PRODUCTOPERATION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `M_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 13 | `SETUPTIME` | `NUMBER` | null | yes |  |  |  |  |  |
| 14 | `UNITRUNTIME` | `NUMBER` | null | yes |  |  |  |  |  |
| 15 | `TEARDOWNTIME` | `NUMBER` | null | yes |  |  |  |  |  |
| 16 | `M_PRODUCTOPERATION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MPRODUCTOPERATION |
| ← referenced by | [ADEMPIERE.M_BOMPRODUCT](../../source/tables/adempiere.m_bomproduct.md) | M_PRODUCTOPERATION_ID → M_PRODUCTOPERATION_ID | MPRODUCTOP_MBOMPRODUCT |
| ← referenced by | [ADEMPIERE.M_OPERATIONRESOURCE](../../source/tables/adempiere.m_operationresource.md) | M_PRODUCTOPERATION_ID → M_PRODUCTOPERATION_ID | MPRODUCTOP_MOPRESOURCE |

```mermaid
erDiagram
  ADEMPIERE_M_PRODUCTOPERATION {
    NUMBER M_PRODUCTOPERATION_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    NUMBER M_PRODUCT_ID FK
    NUMBER SETUPTIME
    NUMBER UNITRUNTIME
    NUMBER TEARDOWNTIME
    VARCHAR2 M_PRODUCTOPERATION_UU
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
  ADEMPIERE_M_BOMPRODUCT {
    NUMBER M_BOMPRODUCT_ID PK
    NUMBER M_BOM_ID FK
    NUMBER M_PRODUCTBOM_ID FK
    NUMBER M_CHANGENOTICE_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_BOMALTERNATIVE_ID FK
    NUMBER M_PRODUCTOPERATION_ID FK
  }
  ADEMPIERE_M_OPERATIONRESOURCE {
    NUMBER M_OPERATIONRESOURCE_ID PK
    NUMBER M_PRODUCTOPERATION_ID FK
    NUMBER A_ASSET_ID FK
    NUMBER C_JOB_ID FK
  }
  ADEMPIERE_M_PRODUCTOPERATION }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_BOMPRODUCT }o--o| ADEMPIERE_M_PRODUCTOPERATION : "M_PRODUCTOPERATION_ID"
  ADEMPIERE_M_BOMPRODUCT }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCTBOM_ID"
  ADEMPIERE_M_OPERATIONRESOURCE }o--|| ADEMPIERE_M_PRODUCTOPERATION : "M_PRODUCTOPERATION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_PRODUCTOPERATION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_PRODUCTOPERATION](../../target/silver/tables/adempiere__m_productoperation.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_PRODUCTOPERATION_ID` | `ADEMPIERE__M_PRODUCTOPERATION.M_PRODUCTOPERATION_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_PRODUCTOPERATION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_PRODUCTOPERATION.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_PRODUCTOPERATION.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_PRODUCTOPERATION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_PRODUCTOPERATION.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_PRODUCTOPERATION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_PRODUCTOPERATION.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__M_PRODUCTOPERATION.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_PRODUCTOPERATION.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__M_PRODUCTOPERATION.HELP` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__M_PRODUCTOPERATION.M_PRODUCT_ID` |  |  |
| `SETUPTIME` | `ADEMPIERE__M_PRODUCTOPERATION.SETUPTIME` |  |  |
| `UNITRUNTIME` | `ADEMPIERE__M_PRODUCTOPERATION.UNITRUNTIME` |  |  |
| `TEARDOWNTIME` | `ADEMPIERE__M_PRODUCTOPERATION.TEARDOWNTIME` |  |  |
| `M_PRODUCTOPERATION_UU` | `ADEMPIERE__M_PRODUCTOPERATION.M_PRODUCTOPERATION_UU` |  |  |
