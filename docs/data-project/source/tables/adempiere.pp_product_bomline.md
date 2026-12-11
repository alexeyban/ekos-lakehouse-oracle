---
title: "ADEMPIERE.PP_PRODUCT_BOMLINE"
order: 875
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6c0008
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PP_PRODUCT_BOMLINE

<!-- ekos:manual id="source-adempiere.pp_product_bomline" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `FEATURE` | `VARCHAR2(30 CHAR)` | null |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 3 | `ASSAY` | `NUMBER` | null |  |  |  |  |  |  |
| 4 | `BACKFLUSHGROUP` | `VARCHAR2(20 CHAR)` | null |  |  |  |  |  |  |
| 5 | `C_UOM_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_UOM.C_UOM_ID](../../source/tables/adempiere.c_uom.md) |  |  |  |
| 6 | `COMPONENTTYPE` | `CHAR(2)` | null | yes |  |  |  |  |  |
| 7 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 10 | `FORECAST` | `NUMBER` | null |  |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 13 | `ISCRITICAL` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 14 | `ISQTYPERCENTAGE` | `CHAR(1)` | null |  |  |  |  |  |  |
| 15 | `ISSUEMETHOD` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 16 | `LEADTIMEOFFSET` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 17 | `LINE` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 18 | `M_ATTRIBUTESETINSTANCE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_ATTRIBUTESETINSTANCE.M_ATTRIBUTESETINSTANCE_ID](../../source/tables/adempiere.m_attributesetinstance.md) |  |  |  |
| 19 | `M_CHANGENOTICE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_CHANGENOTICE.M_CHANGENOTICE_ID](../../source/tables/adempiere.m_changenotice.md) |  |  |  |
| 20 | `M_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 21 | `PP_PRODUCT_BOMLINE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 22 | `PP_PRODUCT_BOM_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.PP_PRODUCT_BOM.PP_PRODUCT_BOM_ID](../../source/tables/adempiere.pp_product_bom.md) |  |  |  |
| 23 | `QTYBOM` | `NUMBER` | null |  |  |  |  |  |  |
| 24 | `QTYBATCH` | `NUMBER` | null |  |  |  |  |  |  |
| 25 | `SCRAP` | `NUMBER` | null |  |  |  |  |  |  |
| 26 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 27 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 28 | `VALIDFROM` | `DATE` | null | yes |  |  |  |  |  |
| 29 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 30 | `VALIDTO` | `DATE` | null |  |  |  |  |  |  |
| 31 | `COSTALLOCATIONPERC` | `NUMBER` | null | yes |  |  |  |  |  |
| 32 | `PP_PRODUCT_BOMLINE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_UOM](../../source/tables/adempiere.c_uom.md) | C_UOM_ID → C_UOM_ID | CUOM_PPPRODUCTBOMLINE |
| → references | [ADEMPIERE.M_ATTRIBUTESETINSTANCE](../../source/tables/adempiere.m_attributesetinstance.md) | M_ATTRIBUTESETINSTANCE_ID → M_ATTRIBUTESETINSTANCE_ID | MATTRIBUTESETINSTANCE_PPPRODBL |
| → references | [ADEMPIERE.M_CHANGENOTICE](../../source/tables/adempiere.m_changenotice.md) | M_CHANGENOTICE_ID → M_CHANGENOTICE_ID | MCHANGENOTICE_PPPRODUCTBOMLINE |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_PPPRODUCTBOMLINE |
| → references | [ADEMPIERE.PP_PRODUCT_BOM](../../source/tables/adempiere.pp_product_bom.md) | PP_PRODUCT_BOM_ID → PP_PRODUCT_BOM_ID | PPPRODUCTBOM_PPPRODUCTBOMLINE |
| ← referenced by | [ADEMPIERE.PP_PRODUCT_BOMLINE_TRL](../../source/tables/adempiere.pp_product_bomline_trl.md) | PP_PRODUCT_BOMLINE_ID → PP_PRODUCT_BOMLINE_ID | PPPRODUCTBOMLINE_PPPRODUCTBOML |

```mermaid
erDiagram
  ADEMPIERE_PP_PRODUCT_BOMLINE {
    VARCHAR2 FEATURE
    NUMBER AD_ORG_ID
    NUMBER ASSAY
    VARCHAR2 BACKFLUSHGROUP
    NUMBER C_UOM_ID FK
    CHAR COMPONENTTYPE
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    NUMBER FORECAST
    VARCHAR2 HELP
    CHAR ISACTIVE
    CHAR ISCRITICAL
    CHAR ISQTYPERCENTAGE
    CHAR ISSUEMETHOD
    NUMBER LEADTIMEOFFSET
    NUMBER LINE
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_CHANGENOTICE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER PP_PRODUCT_BOMLINE_ID PK
    NUMBER PP_PRODUCT_BOM_ID FK
    NUMBER QTYBOM
    NUMBER QTYBATCH
    NUMBER SCRAP
    DATE UPDATED
    NUMBER UPDATEDBY
    DATE VALIDFROM
    NUMBER AD_CLIENT_ID
    DATE VALIDTO
    NUMBER COSTALLOCATIONPERC
    VARCHAR2 PP_PRODUCT_BOMLINE_UU
  }
  ADEMPIERE_C_UOM {
    NUMBER C_UOM_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_M_ATTRIBUTESETINSTANCE {
    NUMBER M_ATTRIBUTESETINSTANCE_ID PK
    NUMBER M_ATTRIBUTESET_ID FK
    NUMBER M_LOT_ID FK
  }
  ADEMPIERE_M_CHANGENOTICE {
    NUMBER M_CHANGENOTICE_ID PK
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
  ADEMPIERE_PP_PRODUCT_BOM {
    NUMBER M_CHANGENOTICE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER PP_PRODUCT_BOM_ID PK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER C_UOM_ID FK
  }
  ADEMPIERE_PP_PRODUCT_BOMLINE_TRL {
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER PP_PRODUCT_BOMLINE_ID PK,FK
  }
  ADEMPIERE_PP_PRODUCT_BOMLINE }o--o| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_PP_PRODUCT_BOMLINE }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_PP_PRODUCT_BOMLINE }o--o| ADEMPIERE_M_CHANGENOTICE : "M_CHANGENOTICE_ID"
  ADEMPIERE_PP_PRODUCT_BOMLINE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_PP_PRODUCT_BOMLINE }o--|| ADEMPIERE_PP_PRODUCT_BOM : "PP_PRODUCT_BOM_ID"
  ADEMPIERE_M_PRODUCT }o--|| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_PP_PRODUCT_BOM }o--o| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_PP_PRODUCT_BOM }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_PP_PRODUCT_BOM }o--o| ADEMPIERE_M_CHANGENOTICE : "M_CHANGENOTICE_ID"
  ADEMPIERE_PP_PRODUCT_BOM }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_PP_PRODUCT_BOMLINE_TRL }o--|| ADEMPIERE_PP_PRODUCT_BOMLINE : "PP_PRODUCT_BOMLINE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PP_PRODUCT_BOMLINE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PP_PRODUCT_BOMLINE](../../target/silver/tables/adempiere__pp_product_bomline.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `FEATURE` | `ADEMPIERE__PP_PRODUCT_BOMLINE.FEATURE` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PP_PRODUCT_BOMLINE.AD_ORG_ID` |  |  |
| `ASSAY` | `ADEMPIERE__PP_PRODUCT_BOMLINE.ASSAY` |  |  |
| `BACKFLUSHGROUP` | `ADEMPIERE__PP_PRODUCT_BOMLINE.BACKFLUSHGROUP` |  |  |
| `C_UOM_ID` | `ADEMPIERE__PP_PRODUCT_BOMLINE.C_UOM_ID` |  |  |
| `COMPONENTTYPE` | `ADEMPIERE__PP_PRODUCT_BOMLINE.COMPONENTTYPE` |  |  |
| `CREATED` | `ADEMPIERE__PP_PRODUCT_BOMLINE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PP_PRODUCT_BOMLINE.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__PP_PRODUCT_BOMLINE.DESCRIPTION` |  |  |
| `FORECAST` | `ADEMPIERE__PP_PRODUCT_BOMLINE.FORECAST` |  |  |
| `HELP` | `ADEMPIERE__PP_PRODUCT_BOMLINE.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__PP_PRODUCT_BOMLINE.ISACTIVE` |  |  |
| `ISCRITICAL` | `ADEMPIERE__PP_PRODUCT_BOMLINE.ISCRITICAL` |  |  |
| `ISQTYPERCENTAGE` | `ADEMPIERE__PP_PRODUCT_BOMLINE.ISQTYPERCENTAGE` |  |  |
| `ISSUEMETHOD` | `ADEMPIERE__PP_PRODUCT_BOMLINE.ISSUEMETHOD` |  |  |
| `LEADTIMEOFFSET` | `ADEMPIERE__PP_PRODUCT_BOMLINE.LEADTIMEOFFSET` |  |  |
| `LINE` | `ADEMPIERE__PP_PRODUCT_BOMLINE.LINE` |  |  |
| `M_ATTRIBUTESETINSTANCE_ID` | `ADEMPIERE__PP_PRODUCT_BOMLINE.M_ATTRIBUTESETINSTANCE_ID` |  |  |
| `M_CHANGENOTICE_ID` | `ADEMPIERE__PP_PRODUCT_BOMLINE.M_CHANGENOTICE_ID` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__PP_PRODUCT_BOMLINE.M_PRODUCT_ID` |  |  |
| `PP_PRODUCT_BOMLINE_ID` | `ADEMPIERE__PP_PRODUCT_BOMLINE.PP_PRODUCT_BOMLINE_ID` |  |  |
| `PP_PRODUCT_BOM_ID` | `ADEMPIERE__PP_PRODUCT_BOMLINE.PP_PRODUCT_BOM_ID` |  |  |
| `QTYBOM` | `ADEMPIERE__PP_PRODUCT_BOMLINE.QTYBOM` |  |  |
| `QTYBATCH` | `ADEMPIERE__PP_PRODUCT_BOMLINE.QTYBATCH` |  |  |
| `SCRAP` | `ADEMPIERE__PP_PRODUCT_BOMLINE.SCRAP` |  |  |
| `UPDATED` | `ADEMPIERE__PP_PRODUCT_BOMLINE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PP_PRODUCT_BOMLINE.UPDATEDBY` |  |  |
| `VALIDFROM` | `ADEMPIERE__PP_PRODUCT_BOMLINE.VALIDFROM` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__PP_PRODUCT_BOMLINE.AD_CLIENT_ID` |  |  |
| `VALIDTO` | `ADEMPIERE__PP_PRODUCT_BOMLINE.VALIDTO` |  |  |
| `COSTALLOCATIONPERC` | `ADEMPIERE__PP_PRODUCT_BOMLINE.COSTALLOCATIONPERC` |  |  |
| `PP_PRODUCT_BOMLINE_UU` | `ADEMPIERE__PP_PRODUCT_BOMLINE.PP_PRODUCT_BOMLINE_UU` |  |  |
