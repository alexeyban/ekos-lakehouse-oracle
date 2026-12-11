---
title: "ADEMPIERE.M_DISTRIBUTIONRUNLINE"
order: 736
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.bfc494
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_DISTRIBUTIONRUNLINE

<!-- ekos:manual id="source-adempiere.m_distributionrunline" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_DISTRIBUTIONRUNLINE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `M_DISTRIBUTIONRUN_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_DISTRIBUTIONRUN.M_DISTRIBUTIONRUN_ID](../../source/tables/adempiere.m_distributionrun.md) |  |  |  |
| 10 | `LINE` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 12 | `M_DISTRIBUTIONLIST_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_DISTRIBUTIONLIST.M_DISTRIBUTIONLIST_ID](../../source/tables/adempiere.m_distributionlist.md) |  |  |  |
| 13 | `M_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 14 | `TOTALQTY` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 15 | `MINQTY` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 16 | `M_DISTRIBUTIONRUNLINE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_DISTRIBUTIONLIST](../../source/tables/adempiere.m_distributionlist.md) | M_DISTRIBUTIONLIST_ID → M_DISTRIBUTIONLIST_ID | MDISTRIBUTIONLIST_RUNLINE |
| → references | [ADEMPIERE.M_DISTRIBUTIONRUN](../../source/tables/adempiere.m_distributionrun.md) | M_DISTRIBUTIONRUN_ID → M_DISTRIBUTIONRUN_ID | MDISTRIBUTIONRUN_LINE |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MDISTRIBUTIONRUN |

```mermaid
erDiagram
  ADEMPIERE_M_DISTRIBUTIONRUNLINE {
    NUMBER M_DISTRIBUTIONRUNLINE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER M_DISTRIBUTIONRUN_ID FK
    NUMBER LINE
    VARCHAR2 DESCRIPTION
    NUMBER M_DISTRIBUTIONLIST_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER TOTALQTY
    NUMBER MINQTY
    VARCHAR2 M_DISTRIBUTIONRUNLINE_UU
  }
  ADEMPIERE_M_DISTRIBUTIONLIST {
    NUMBER M_DISTRIBUTIONLIST_ID PK
  }
  ADEMPIERE_M_DISTRIBUTIONRUN {
    NUMBER M_DISTRIBUTIONRUN_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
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
  ADEMPIERE_M_DISTRIBUTIONRUNLINE }o--|| ADEMPIERE_M_DISTRIBUTIONLIST : "M_DISTRIBUTIONLIST_ID"
  ADEMPIERE_M_DISTRIBUTIONRUNLINE }o--|| ADEMPIERE_M_DISTRIBUTIONRUN : "M_DISTRIBUTIONRUN_ID"
  ADEMPIERE_M_DISTRIBUTIONRUNLINE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_DISTRIBUTIONRUNLINE` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 1 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__M_DISTRIBUTIONRUNLINE](../../target/silver/tables/adempiere__m_distributionrunline.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_DISTRIBUTIONRUNLINE_ID` | `ADEMPIERE__M_DISTRIBUTIONRUNLINE.M_DISTRIBUTIONRUNLINE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_DISTRIBUTIONRUNLINE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_DISTRIBUTIONRUNLINE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_DISTRIBUTIONRUNLINE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_DISTRIBUTIONRUNLINE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_DISTRIBUTIONRUNLINE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_DISTRIBUTIONRUNLINE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_DISTRIBUTIONRUNLINE.UPDATEDBY` |  |  |
| `M_DISTRIBUTIONRUN_ID` | `ADEMPIERE__M_DISTRIBUTIONRUNLINE.M_DISTRIBUTIONRUN_ID` |  |  |
| `LINE` | `ADEMPIERE__M_DISTRIBUTIONRUNLINE.LINE` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_DISTRIBUTIONRUNLINE.DESCRIPTION` |  |  |
| `M_DISTRIBUTIONLIST_ID` | `ADEMPIERE__M_DISTRIBUTIONRUNLINE.M_DISTRIBUTIONLIST_ID` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__M_DISTRIBUTIONRUNLINE.M_PRODUCT_ID` |  |  |
| `TOTALQTY` | `ADEMPIERE__M_DISTRIBUTIONRUNLINE.TOTALQTY` |  |  |
| `MINQTY` | `ADEMPIERE__M_DISTRIBUTIONRUNLINE.MINQTY` |  |  |
| `M_DISTRIBUTIONRUNLINE_UU` | `ADEMPIERE__M_DISTRIBUTIONRUNLINE.M_DISTRIBUTIONRUNLINE_UU` |  |  |
