---
title: "ADEMPIERE.M_PRODUCT_QUALITYTEST"
order: 788
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.5d4055
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_PRODUCT_QUALITYTEST

<!-- ekos:manual id="source-adempiere.m_product_qualitytest" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_PRODUCT_QUALITYTEST_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `M_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 10 | `M_QUALITYTEST_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_QUALITYTEST.M_QUALITYTEST_ID](../../source/tables/adempiere.m_qualitytest.md) |  |  |  |
| 11 | `EXPECTEDRESULT` | `VARCHAR2(255 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `M_PRODUCT_QUALITYTEST_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MPRODUCTQUALITYTEST |
| → references | [ADEMPIERE.M_QUALITYTEST](../../source/tables/adempiere.m_qualitytest.md) | M_QUALITYTEST_ID → M_QUALITYTEST_ID | MQUALITYTEST_MPRODUCTQUALITYTE |

```mermaid
erDiagram
  ADEMPIERE_M_PRODUCT_QUALITYTEST {
    NUMBER M_PRODUCT_QUALITYTEST_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER M_PRODUCT_ID FK
    NUMBER M_QUALITYTEST_ID FK
    VARCHAR2 EXPECTEDRESULT
    VARCHAR2 M_PRODUCT_QUALITYTEST_UU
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
  ADEMPIERE_M_QUALITYTEST {
    NUMBER M_QUALITYTEST_ID PK
  }
  ADEMPIERE_M_PRODUCT_QUALITYTEST }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_PRODUCT_QUALITYTEST }o--|| ADEMPIERE_M_QUALITYTEST : "M_QUALITYTEST_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_PRODUCT_QUALITYTEST` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_PRODUCT_QUALITYTEST](../../target/silver/tables/adempiere__m_product_qualitytest.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_PRODUCT_QUALITYTEST_ID` | `ADEMPIERE__M_PRODUCT_QUALITYTEST.M_PRODUCT_QUALITYTEST_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_PRODUCT_QUALITYTEST.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_PRODUCT_QUALITYTEST.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__M_PRODUCT_QUALITYTEST.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_PRODUCT_QUALITYTEST.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_PRODUCT_QUALITYTEST.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__M_PRODUCT_QUALITYTEST.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_PRODUCT_QUALITYTEST.UPDATEDBY` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__M_PRODUCT_QUALITYTEST.M_PRODUCT_ID` |  |  |
| `M_QUALITYTEST_ID` | `ADEMPIERE__M_PRODUCT_QUALITYTEST.M_QUALITYTEST_ID` |  |  |
| `EXPECTEDRESULT` | `ADEMPIERE__M_PRODUCT_QUALITYTEST.EXPECTEDRESULT` |  |  |
| `M_PRODUCT_QUALITYTEST_UU` | `ADEMPIERE__M_PRODUCT_QUALITYTEST.M_PRODUCT_QUALITYTEST_UU` |  |  |
