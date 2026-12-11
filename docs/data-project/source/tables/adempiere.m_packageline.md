---
title: "ADEMPIERE.M_PACKAGELINE"
order: 765
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.ae9e93
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_PACKAGELINE

<!-- ekos:manual id="source-adempiere.m_packageline" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_PACKAGELINE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `M_PACKAGE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PACKAGE.M_PACKAGE_ID](../../source/tables/adempiere.m_package.md) |  |  |  |
| 10 | `M_INOUTLINE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_INOUTLINE.M_INOUTLINE_ID](../../source/tables/adempiere.m_inoutline.md) |  |  |  |
| 11 | `QTY` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 12 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 13 | `M_PACKAGELINE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 14 | `M_PRODUCT_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 15 | `M_PACKAGEMPS_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.M_PACKAGEMPS.M_PACKAGEMPS_ID](../../source/tables/adempiere.m_packagemps.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_INOUTLINE](../../source/tables/adempiere.m_inoutline.md) | M_INOUTLINE_ID → M_INOUTLINE_ID | MINOUTLINE_MPACKAGELINE |
| → references | [ADEMPIERE.M_PACKAGEMPS](../../source/tables/adempiere.m_packagemps.md) | M_PACKAGEMPS_ID → M_PACKAGEMPS_ID | MPACKAGEMPS_MPACKAGELINE |
| → references | [ADEMPIERE.M_PACKAGE](../../source/tables/adempiere.m_package.md) | M_PACKAGE_ID → M_PACKAGE_ID | MPACKAGE_MPACKAGELINE |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MPACKAGELINE |

```mermaid
erDiagram
  ADEMPIERE_M_PACKAGELINE {
    NUMBER M_PACKAGELINE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER M_PACKAGE_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER QTY
    VARCHAR2 DESCRIPTION
    VARCHAR2 M_PACKAGELINE_UU
    NUMBER M_PRODUCT_ID FK
    NUMBER M_PACKAGEMPS_ID FK
  }
  ADEMPIERE_M_INOUTLINE {
    NUMBER M_INOUTLINE_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER M_INOUT_ID FK
    NUMBER C_ORDERLINE_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_UOM_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER REF_INOUTLINE_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER M_RMALINE_ID FK
    NUMBER REVERSALLINE_ID FK
  }
  ADEMPIERE_M_PACKAGEMPS {
    NUMBER C_UOM_LENGTH_ID FK
    NUMBER C_UOM_WEIGHT_ID FK
    NUMBER M_PACKAGE_ID FK
    NUMBER M_PACKAGEMPS_ID PK
  }
  ADEMPIERE_M_PACKAGE {
    NUMBER M_PACKAGE_ID PK
    NUMBER M_INOUT_ID FK
    NUMBER M_SHIPPER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_UOM_LENGTH_ID FK
    NUMBER C_UOM_WEIGHT_ID FK
    NUMBER C_BP_SHIPPINGACCT_ID FK
    NUMBER M_SHIPPERLABELS_ID FK
    NUMBER M_SHIPPERPACKAGING_ID FK
    NUMBER M_SHIPPERPICKUPTYPES_ID FK
    NUMBER HOLDADDRESS_ID FK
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
  ADEMPIERE_M_PACKAGELINE }o--|| ADEMPIERE_M_INOUTLINE : "M_INOUTLINE_ID"
  ADEMPIERE_M_PACKAGELINE }o--o| ADEMPIERE_M_PACKAGEMPS : "M_PACKAGEMPS_ID"
  ADEMPIERE_M_PACKAGELINE }o--|| ADEMPIERE_M_PACKAGE : "M_PACKAGE_ID"
  ADEMPIERE_M_PACKAGELINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_INOUTLINE }o--o| ADEMPIERE_M_INOUTLINE : "REF_INOUTLINE_ID"
  ADEMPIERE_M_INOUTLINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_INOUTLINE }o--o| ADEMPIERE_M_INOUTLINE : "REVERSALLINE_ID"
  ADEMPIERE_M_PACKAGEMPS }o--|| ADEMPIERE_M_PACKAGE : "M_PACKAGE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_PACKAGELINE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_app, deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_PACKAGELINE](../../target/silver/tables/adempiere__m_packageline.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_PACKAGELINE_ID` | `ADEMPIERE__M_PACKAGELINE.M_PACKAGELINE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_PACKAGELINE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_PACKAGELINE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_PACKAGELINE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_PACKAGELINE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_PACKAGELINE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_PACKAGELINE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_PACKAGELINE.UPDATEDBY` |  |  |
| `M_PACKAGE_ID` | `ADEMPIERE__M_PACKAGELINE.M_PACKAGE_ID` |  |  |
| `M_INOUTLINE_ID` | `ADEMPIERE__M_PACKAGELINE.M_INOUTLINE_ID` |  |  |
| `QTY` | `ADEMPIERE__M_PACKAGELINE.QTY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_PACKAGELINE.DESCRIPTION` |  |  |
| `M_PACKAGELINE_UU` | `ADEMPIERE__M_PACKAGELINE.M_PACKAGELINE_UU` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__M_PACKAGELINE.M_PRODUCT_ID` |  |  |
| `M_PACKAGEMPS_ID` | `ADEMPIERE__M_PACKAGELINE.M_PACKAGEMPS_ID` |  |  |
