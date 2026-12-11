---
title: "ADEMPIERE.M_PRODUCTIONPLAN"
order: 778
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.44e82a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_PRODUCTIONPLAN

<!-- ekos:manual id="source-adempiere.m_productionplan" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_PRODUCTIONPLAN_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `M_PRODUCTION_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRODUCTION.M_PRODUCTION_ID](../../source/tables/adempiere.m_production.md) |  |  |  |
| 10 | `LINE` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `M_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 12 | `PRODUCTIONQTY` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 13 | `M_LOCATOR_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_LOCATOR.M_LOCATOR_ID](../../source/tables/adempiere.m_locator.md) |  |  |  |
| 14 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 15 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `M_PRODUCTIONPLAN_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_LOCATOR](../../source/tables/adempiere.m_locator.md) | M_LOCATOR_ID → M_LOCATOR_ID | MLOCATOR_MPRODUCTIONPLAN |
| → references | [ADEMPIERE.M_PRODUCTION](../../source/tables/adempiere.m_production.md) | M_PRODUCTION_ID → M_PRODUCTION_ID | MPRODUCTION_PLAN |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MPRODUCTIONPLAN |
| ← referenced by | [ADEMPIERE.M_PRODUCTIONLINE](../../source/tables/adempiere.m_productionline.md) | M_PRODUCTIONPLAN_ID → M_PRODUCTIONPLAN_ID | MPRODUCTIONPLAN_LINE |

```mermaid
erDiagram
  ADEMPIERE_M_PRODUCTIONPLAN {
    NUMBER M_PRODUCTIONPLAN_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER M_PRODUCTION_ID FK
    NUMBER LINE
    NUMBER M_PRODUCT_ID FK
    NUMBER PRODUCTIONQTY
    NUMBER M_LOCATOR_ID FK
    VARCHAR2 DESCRIPTION
    CHAR PROCESSED
    VARCHAR2 M_PRODUCTIONPLAN_UU
  }
  ADEMPIERE_M_LOCATOR {
    NUMBER M_LOCATOR_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER M_LOCATORTYPE_ID FK
  }
  ADEMPIERE_M_PRODUCTION {
    NUMBER M_PRODUCTION_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER C_ORDERLINE_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER REVERSAL_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER PP_PRODUCT_BOM_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER C_DOCTYPE_ID FK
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
  ADEMPIERE_M_PRODUCTIONLINE {
    NUMBER M_PRODUCTIONLINE_ID PK
    NUMBER M_PRODUCTIONPLAN_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_PRODUCTION_ID FK
  }
  ADEMPIERE_M_PRODUCTIONPLAN }o--|| ADEMPIERE_M_LOCATOR : "M_LOCATOR_ID"
  ADEMPIERE_M_PRODUCTIONPLAN }o--|| ADEMPIERE_M_PRODUCTION : "M_PRODUCTION_ID"
  ADEMPIERE_M_PRODUCTIONPLAN }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_PRODUCTION }o--|| ADEMPIERE_M_LOCATOR : "M_LOCATOR_ID"
  ADEMPIERE_M_PRODUCTION }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_PRODUCTION }o--o| ADEMPIERE_M_PRODUCTION : "REVERSAL_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_M_LOCATOR : "M_LOCATOR_ID"
  ADEMPIERE_M_PRODUCTIONLINE }o--|| ADEMPIERE_M_LOCATOR : "M_LOCATOR_ID"
  ADEMPIERE_M_PRODUCTIONLINE }o--o| ADEMPIERE_M_PRODUCTIONPLAN : "M_PRODUCTIONPLAN_ID"
  ADEMPIERE_M_PRODUCTIONLINE }o--|| ADEMPIERE_M_PRODUCTION : "M_PRODUCTION_ID"
  ADEMPIERE_M_PRODUCTIONLINE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_PRODUCTIONPLAN` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_PRODUCTIONPLAN](../../target/silver/tables/adempiere__m_productionplan.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_PRODUCTIONPLAN_ID` | `ADEMPIERE__M_PRODUCTIONPLAN.M_PRODUCTIONPLAN_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_PRODUCTIONPLAN.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_PRODUCTIONPLAN.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_PRODUCTIONPLAN.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_PRODUCTIONPLAN.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_PRODUCTIONPLAN.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_PRODUCTIONPLAN.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_PRODUCTIONPLAN.UPDATEDBY` |  |  |
| `M_PRODUCTION_ID` | `ADEMPIERE__M_PRODUCTIONPLAN.M_PRODUCTION_ID` |  |  |
| `LINE` | `ADEMPIERE__M_PRODUCTIONPLAN.LINE` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__M_PRODUCTIONPLAN.M_PRODUCT_ID` |  |  |
| `PRODUCTIONQTY` | `ADEMPIERE__M_PRODUCTIONPLAN.PRODUCTIONQTY` |  |  |
| `M_LOCATOR_ID` | `ADEMPIERE__M_PRODUCTIONPLAN.M_LOCATOR_ID` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_PRODUCTIONPLAN.DESCRIPTION` |  |  |
| `PROCESSED` | `ADEMPIERE__M_PRODUCTIONPLAN.PROCESSED` |  |  |
| `M_PRODUCTIONPLAN_UU` | `ADEMPIERE__M_PRODUCTIONPLAN.M_PRODUCTIONPLAN_UU` |  |  |
