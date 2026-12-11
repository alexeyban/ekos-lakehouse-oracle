---
title: "ADEMPIERE.M_BOM"
order: 714
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6c18f2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_BOM

<!-- ekos:manual id="source-adempiere.m_bom" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_BOM_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `M_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 10 | `M_CHANGENOTICE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_CHANGENOTICE.M_CHANGENOTICE_ID](../../source/tables/adempiere.m_changenotice.md) |  |  |  |
| 11 | `BOMTYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 12 | `BOMUSE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 13 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 14 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 15 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 16 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 17 | `M_BOM_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_CHANGENOTICE](../../source/tables/adempiere.m_changenotice.md) | M_CHANGENOTICE_ID → M_CHANGENOTICE_ID | MCN_MBOM |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MBOM |
| ← referenced by | [ADEMPIERE.M_BOMPRODUCT](../../source/tables/adempiere.m_bomproduct.md) | M_BOM_ID → M_BOM_ID | MBOM_MBOMPRODUCT |
| ← referenced by | [ADEMPIERE.R_GROUP](../../source/tables/adempiere.r_group.md) | M_BOM_ID → M_BOM_ID | MBOM_RGROUP |

```mermaid
erDiagram
  ADEMPIERE_M_BOM {
    NUMBER M_BOM_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER M_PRODUCT_ID FK
    NUMBER M_CHANGENOTICE_ID FK
    CHAR BOMTYPE
    CHAR BOMUSE
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    CHAR PROCESSING
    VARCHAR2 M_BOM_UU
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
  ADEMPIERE_M_BOMPRODUCT {
    NUMBER M_BOMPRODUCT_ID PK
    NUMBER M_BOM_ID FK
    NUMBER M_PRODUCTBOM_ID FK
    NUMBER M_CHANGENOTICE_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_BOMALTERNATIVE_ID FK
    NUMBER M_PRODUCTOPERATION_ID FK
  }
  ADEMPIERE_R_GROUP {
    NUMBER R_GROUP_ID PK
    NUMBER M_BOM_ID FK
    NUMBER M_CHANGENOTICE_ID FK
    NUMBER PP_PRODUCT_BOM_ID FK
  }
  ADEMPIERE_M_BOM }o--o| ADEMPIERE_M_CHANGENOTICE : "M_CHANGENOTICE_ID"
  ADEMPIERE_M_BOM }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_BOMPRODUCT }o--|| ADEMPIERE_M_BOM : "M_BOM_ID"
  ADEMPIERE_M_BOMPRODUCT }o--o| ADEMPIERE_M_CHANGENOTICE : "M_CHANGENOTICE_ID"
  ADEMPIERE_M_BOMPRODUCT }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCTBOM_ID"
  ADEMPIERE_R_GROUP }o--o| ADEMPIERE_M_BOM : "M_BOM_ID"
  ADEMPIERE_R_GROUP }o--o| ADEMPIERE_M_CHANGENOTICE : "M_CHANGENOTICE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_BOM` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_BOM](../../target/silver/tables/adempiere__m_bom.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_BOM_ID` | `ADEMPIERE__M_BOM.M_BOM_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_BOM.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_BOM.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_BOM.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_BOM.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_BOM.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_BOM.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_BOM.UPDATEDBY` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__M_BOM.M_PRODUCT_ID` |  |  |
| `M_CHANGENOTICE_ID` | `ADEMPIERE__M_BOM.M_CHANGENOTICE_ID` |  |  |
| `BOMTYPE` | `ADEMPIERE__M_BOM.BOMTYPE` |  |  |
| `BOMUSE` | `ADEMPIERE__M_BOM.BOMUSE` |  |  |
| `NAME` | `ADEMPIERE__M_BOM.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_BOM.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__M_BOM.HELP` |  |  |
| `PROCESSING` | `ADEMPIERE__M_BOM.PROCESSING` |  |  |
| `M_BOM_UU` | `ADEMPIERE__M_BOM.M_BOM_UU` |  |  |
