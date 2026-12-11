---
title: "ADEMPIERE.M_PRODUCTDOWNLOAD"
order: 774
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.bc949d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_PRODUCTDOWNLOAD

<!-- ekos:manual id="source-adempiere.m_productdownload" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_PRODUCTDOWNLOAD_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `M_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `DOWNLOADURL` | `VARCHAR2(120 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `M_PRODUCTDOWNLOAD_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MPRODUCTDOWNLOAD |
| ← referenced by | [ADEMPIERE.A_ASSET_DELIVERY](../../source/tables/adempiere.a_asset_delivery.md) | M_PRODUCTDOWNLOAD_ID → M_PRODUCTDOWNLOAD_ID | MPRODUCTDL_AASSETDELIVERY |

```mermaid
erDiagram
  ADEMPIERE_M_PRODUCTDOWNLOAD {
    NUMBER M_PRODUCTDOWNLOAD_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER M_PRODUCT_ID FK
    VARCHAR2 NAME
    VARCHAR2 DOWNLOADURL
    VARCHAR2 M_PRODUCTDOWNLOAD_UU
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
  ADEMPIERE_A_ASSET_DELIVERY {
    NUMBER A_ASSET_DELIVERY_ID PK
    NUMBER A_ASSET_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER M_PRODUCTDOWNLOAD_ID FK
  }
  ADEMPIERE_M_PRODUCTDOWNLOAD }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_A_ASSET_DELIVERY }o--o| ADEMPIERE_M_PRODUCTDOWNLOAD : "M_PRODUCTDOWNLOAD_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_PRODUCTDOWNLOAD` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_PRODUCTDOWNLOAD](../../target/silver/tables/adempiere__m_productdownload.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_PRODUCTDOWNLOAD_ID` | `ADEMPIERE__M_PRODUCTDOWNLOAD.M_PRODUCTDOWNLOAD_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_PRODUCTDOWNLOAD.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_PRODUCTDOWNLOAD.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_PRODUCTDOWNLOAD.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_PRODUCTDOWNLOAD.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_PRODUCTDOWNLOAD.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_PRODUCTDOWNLOAD.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_PRODUCTDOWNLOAD.UPDATEDBY` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__M_PRODUCTDOWNLOAD.M_PRODUCT_ID` |  |  |
| `NAME` | `ADEMPIERE__M_PRODUCTDOWNLOAD.NAME` |  |  |
| `DOWNLOADURL` | `ADEMPIERE__M_PRODUCTDOWNLOAD.DOWNLOADURL` |  |  |
| `M_PRODUCTDOWNLOAD_UU` | `ADEMPIERE__M_PRODUCTDOWNLOAD.M_PRODUCTDOWNLOAD_UU` |  |  |
