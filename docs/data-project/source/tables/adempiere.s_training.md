---
title: "ADEMPIERE.S_TRAINING"
order: 919
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.9fdeba
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.S_TRAINING

<!-- ekos:manual id="source-adempiere.s_training" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `S_TRAINING_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `DOCUMENTNOTE` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  | Order/Invoice/.. additional note |
| 13 | `IMAGEURL` | `VARCHAR2(120 CHAR)` | null |  |  |  |  |  |  |
| 14 | `DESCRIPTIONURL` | `VARCHAR2(120 CHAR)` | null |  |  |  |  |  |  |
| 15 | `M_PRODUCT_CATEGORY_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRODUCT_CATEGORY.M_PRODUCT_CATEGORY_ID](../../source/tables/adempiere.m_product_category.md) |  |  |  |
| 16 | `C_TAXCATEGORY_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_TAXCATEGORY.C_TAXCATEGORY_ID](../../source/tables/adempiere.c_taxcategory.md) |  |  |  |
| 17 | `C_UOM_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_UOM.C_UOM_ID](../../source/tables/adempiere.c_uom.md) |  |  |  |
| 18 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 19 | `S_TRAINING_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_TAXCATEGORY](../../source/tables/adempiere.c_taxcategory.md) | C_TAXCATEGORY_ID → C_TAXCATEGORY_ID | CTAXCATEGORY_STRAINING |
| → references | [ADEMPIERE.C_UOM](../../source/tables/adempiere.c_uom.md) | C_UOM_ID → C_UOM_ID | CUOM_STRAINING |
| → references | [ADEMPIERE.M_PRODUCT_CATEGORY](../../source/tables/adempiere.m_product_category.md) | M_PRODUCT_CATEGORY_ID → M_PRODUCT_CATEGORY_ID | MPRODUCTCATEGORY_STRAINING |
| ← referenced by | [ADEMPIERE.S_TRAINING_CLASS](../../source/tables/adempiere.s_training_class.md) | S_TRAINING_ID → S_TRAINING_ID | STRAINING_STRAININGCLASS |

```mermaid
erDiagram
  ADEMPIERE_S_TRAINING {
    NUMBER S_TRAINING_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    NUMBER UPDATEDBY
    DATE UPDATED
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    VARCHAR2 DOCUMENTNOTE "Order/Invoice/.. additional note"
    VARCHAR2 IMAGEURL
    VARCHAR2 DESCRIPTIONURL
    NUMBER M_PRODUCT_CATEGORY_ID FK
    NUMBER C_TAXCATEGORY_ID FK
    NUMBER C_UOM_ID FK
    CHAR PROCESSING
    VARCHAR2 S_TRAINING_UU
  }
  ADEMPIERE_C_TAXCATEGORY {
    NUMBER C_TAXCATEGORY_ID PK
  }
  ADEMPIERE_C_UOM {
    NUMBER C_UOM_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_M_PRODUCT_CATEGORY {
    NUMBER M_PRODUCT_CATEGORY_ID PK
    NUMBER A_ASSET_GROUP_ID FK
    NUMBER AD_PRINTCOLOR_ID FK
    NUMBER M_PRODUCT_CATEGORY_PARENT_ID FK
  }
  ADEMPIERE_S_TRAINING_CLASS {
    NUMBER S_TRAINING_CLASS_ID PK
    NUMBER S_TRAINING_ID FK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_S_TRAINING }o--|| ADEMPIERE_C_TAXCATEGORY : "C_TAXCATEGORY_ID"
  ADEMPIERE_S_TRAINING }o--|| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_S_TRAINING }o--|| ADEMPIERE_M_PRODUCT_CATEGORY : "M_PRODUCT_CATEGORY_ID"
  ADEMPIERE_M_PRODUCT_CATEGORY }o--o| ADEMPIERE_M_PRODUCT_CATEGORY : "M_PRODUCT_CATEGORY_PARENT_ID"
  ADEMPIERE_S_TRAINING_CLASS }o--|| ADEMPIERE_S_TRAINING : "S_TRAINING_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.S_TRAINING` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__S_TRAINING](../../target/silver/tables/adempiere__s_training.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `S_TRAINING_ID` | `ADEMPIERE__S_TRAINING.S_TRAINING_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__S_TRAINING.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__S_TRAINING.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__S_TRAINING.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__S_TRAINING.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__S_TRAINING.CREATEDBY` |  |  |
| `UPDATEDBY` | `ADEMPIERE__S_TRAINING.UPDATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__S_TRAINING.UPDATED` |  |  |
| `NAME` | `ADEMPIERE__S_TRAINING.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__S_TRAINING.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__S_TRAINING.HELP` |  |  |
| `DOCUMENTNOTE` | `ADEMPIERE__S_TRAINING.DOCUMENTNOTE` |  |  |
| `IMAGEURL` | `ADEMPIERE__S_TRAINING.IMAGEURL` |  |  |
| `DESCRIPTIONURL` | `ADEMPIERE__S_TRAINING.DESCRIPTIONURL` |  |  |
| `M_PRODUCT_CATEGORY_ID` | `ADEMPIERE__S_TRAINING.M_PRODUCT_CATEGORY_ID` |  |  |
| `C_TAXCATEGORY_ID` | `ADEMPIERE__S_TRAINING.C_TAXCATEGORY_ID` |  |  |
| `C_UOM_ID` | `ADEMPIERE__S_TRAINING.C_UOM_ID` |  |  |
| `PROCESSING` | `ADEMPIERE__S_TRAINING.PROCESSING` |  |  |
| `S_TRAINING_UU` | `ADEMPIERE__S_TRAINING.S_TRAINING_UU` |  |  |
