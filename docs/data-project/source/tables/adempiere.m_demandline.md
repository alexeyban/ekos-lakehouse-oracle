---
title: "ADEMPIERE.M_DEMANDLINE"
order: 729
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.8108e5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_DEMANDLINE

<!-- ekos:manual id="source-adempiere.m_demandline" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_DEMANDLINE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `M_DEMAND_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_DEMAND.M_DEMAND_ID](../../source/tables/adempiere.m_demand.md) |  |  |  |
| 10 | `C_PERIOD_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_PERIOD.C_PERIOD_ID](../../source/tables/adempiere.c_period.md) |  |  |  |
| 11 | `QTY` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 12 | `M_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 13 | `QTYCALCULATED` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 14 | `M_DEMANDLINE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_PERIOD](../../source/tables/adempiere.c_period.md) | C_PERIOD_ID → C_PERIOD_ID | CPERIOD_MDEMANDLINE |
| → references | [ADEMPIERE.M_DEMAND](../../source/tables/adempiere.m_demand.md) | M_DEMAND_ID → M_DEMAND_ID | MDEMAND_MDEMANDLINE |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MDEMANDLINE |
| ← referenced by | [ADEMPIERE.M_DEMANDDETAIL](../../source/tables/adempiere.m_demanddetail.md) | M_DEMANDLINE_ID → M_DEMANDLINE_ID | MDEMANDLINE_MDEMANDDETAIL |

```mermaid
erDiagram
  ADEMPIERE_M_DEMANDLINE {
    NUMBER M_DEMANDLINE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER M_DEMAND_ID FK
    NUMBER C_PERIOD_ID FK
    NUMBER QTY
    NUMBER M_PRODUCT_ID FK
    NUMBER QTYCALCULATED
    VARCHAR2 M_DEMANDLINE_UU
  }
  ADEMPIERE_C_PERIOD {
    NUMBER C_PERIOD_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_YEAR_ID FK
  }
  ADEMPIERE_M_DEMAND {
    NUMBER M_DEMAND_ID PK
    NUMBER C_CALENDAR_ID FK
    NUMBER C_YEAR_ID FK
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
  ADEMPIERE_M_DEMANDDETAIL {
    NUMBER M_DEMANDDETAIL_ID PK
    NUMBER M_DEMANDLINE_ID FK
    NUMBER M_FORECASTLINE_ID FK
    NUMBER M_REQUISITIONLINE_ID FK
    NUMBER C_ORDERLINE_ID FK
  }
  ADEMPIERE_M_DEMANDLINE }o--|| ADEMPIERE_C_PERIOD : "C_PERIOD_ID"
  ADEMPIERE_M_DEMANDLINE }o--|| ADEMPIERE_M_DEMAND : "M_DEMAND_ID"
  ADEMPIERE_M_DEMANDLINE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_DEMANDDETAIL }o--|| ADEMPIERE_M_DEMANDLINE : "M_DEMANDLINE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_DEMANDLINE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_DEMANDLINE](../../target/silver/tables/adempiere__m_demandline.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_DEMANDLINE_ID` | `ADEMPIERE__M_DEMANDLINE.M_DEMANDLINE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_DEMANDLINE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_DEMANDLINE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_DEMANDLINE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_DEMANDLINE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_DEMANDLINE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_DEMANDLINE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_DEMANDLINE.UPDATEDBY` |  |  |
| `M_DEMAND_ID` | `ADEMPIERE__M_DEMANDLINE.M_DEMAND_ID` |  |  |
| `C_PERIOD_ID` | `ADEMPIERE__M_DEMANDLINE.C_PERIOD_ID` |  |  |
| `QTY` | `ADEMPIERE__M_DEMANDLINE.QTY` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__M_DEMANDLINE.M_PRODUCT_ID` |  |  |
| `QTYCALCULATED` | `ADEMPIERE__M_DEMANDLINE.QTYCALCULATED` |  |  |
| `M_DEMANDLINE_UU` | `ADEMPIERE__M_DEMANDLINE.M_DEMANDLINE_UU` |  |  |
