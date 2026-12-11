---
title: "ADEMPIERE.C_UOM_CONVERSION"
order: 633
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.f71cfd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_UOM_CONVERSION

<!-- ekos:manual id="source-adempiere.c_uom_conversion" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_UOM_CONVERSION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `C_UOM_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_UOM.C_UOM_ID](../../source/tables/adempiere.c_uom.md) |  |  |  |
| 10 | `C_UOM_TO_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_UOM.C_UOM_ID](../../source/tables/adempiere.c_uom.md) |  |  |  |
| 11 | `MULTIPLYRATE` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 12 | `DIVIDERATE` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 13 | `M_PRODUCT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 14 | `C_UOM_CONVERSION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_UOM](../../source/tables/adempiere.c_uom.md) | C_UOM_ID → C_UOM_ID | CUOM_CUOMCONVERSION |
| → references | [ADEMPIERE.C_UOM](../../source/tables/adempiere.c_uom.md) | C_UOM_TO_ID → C_UOM_ID | C_UOMCONVERSIONTO |
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | C_UOM_CONVERSIONCLIENT |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | C_UOM_CONVERSIONORG |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_CUOMCONVERSION |

```mermaid
erDiagram
  ADEMPIERE_C_UOM_CONVERSION {
    NUMBER C_UOM_CONVERSION_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER C_UOM_ID FK
    NUMBER C_UOM_TO_ID FK
    NUMBER MULTIPLYRATE
    NUMBER DIVIDERATE
    NUMBER M_PRODUCT_ID FK
    VARCHAR2 C_UOM_CONVERSION_UU
  }
  ADEMPIERE_C_UOM {
    NUMBER C_UOM_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_AD_CLIENT {
    NUMBER AD_CLIENT_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_PASSWORDRULE_ID FK
  }
  ADEMPIERE_AD_ORG {
    NUMBER AD_ORG_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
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
  ADEMPIERE_C_UOM_CONVERSION }o--|| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_C_UOM_CONVERSION }o--|| ADEMPIERE_C_UOM : "C_UOM_TO_ID"
  ADEMPIERE_C_UOM_CONVERSION }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_UOM_CONVERSION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_UOM_CONVERSION }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_UOM }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_UOM }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_PRODUCT }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_PRODUCT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_PRODUCT }o--|| ADEMPIERE_C_UOM : "C_UOM_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_UOM_CONVERSION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_app, deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_UOM_CONVERSION](../../target/silver/tables/adempiere__c_uom_conversion.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_UOM_CONVERSION_ID` | `ADEMPIERE__C_UOM_CONVERSION.C_UOM_CONVERSION_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_UOM_CONVERSION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_UOM_CONVERSION.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_UOM_CONVERSION.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_UOM_CONVERSION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_UOM_CONVERSION.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_UOM_CONVERSION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_UOM_CONVERSION.UPDATEDBY` |  |  |
| `C_UOM_ID` | `ADEMPIERE__C_UOM_CONVERSION.C_UOM_ID` |  |  |
| `C_UOM_TO_ID` | `ADEMPIERE__C_UOM_CONVERSION.C_UOM_TO_ID` |  |  |
| `MULTIPLYRATE` | `ADEMPIERE__C_UOM_CONVERSION.MULTIPLYRATE` |  |  |
| `DIVIDERATE` | `ADEMPIERE__C_UOM_CONVERSION.DIVIDERATE` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__C_UOM_CONVERSION.M_PRODUCT_ID` |  |  |
| `C_UOM_CONVERSION_UU` | `ADEMPIERE__C_UOM_CONVERSION.C_UOM_CONVERSION_UU` |  |  |
