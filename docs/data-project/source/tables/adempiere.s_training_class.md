---
title: "ADEMPIERE.S_TRAINING_CLASS"
order: 920
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.50ecf2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.S_TRAINING_CLASS

<!-- ekos:manual id="source-adempiere.s_training_class" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `S_TRAINING_CLASS_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `S_TRAINING_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.S_TRAINING.S_TRAINING_ID](../../source/tables/adempiere.s_training.md) |  |  |  |
| 10 | `M_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 11 | `STARTDATE` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 12 | `ENDDATE` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 13 | `S_TRAINING_CLASS_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_STRAININGCLASS |
| → references | [ADEMPIERE.S_TRAINING](../../source/tables/adempiere.s_training.md) | S_TRAINING_ID → S_TRAINING_ID | STRAINING_STRAININGCLASS |

```mermaid
erDiagram
  ADEMPIERE_S_TRAINING_CLASS {
    NUMBER S_TRAINING_CLASS_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER S_TRAINING_ID FK
    NUMBER M_PRODUCT_ID FK
    DATE STARTDATE
    DATE ENDDATE
    VARCHAR2 S_TRAINING_CLASS_UU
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
  ADEMPIERE_S_TRAINING {
    NUMBER S_TRAINING_ID PK
    NUMBER M_PRODUCT_CATEGORY_ID FK
    NUMBER C_TAXCATEGORY_ID FK
    NUMBER C_UOM_ID FK
  }
  ADEMPIERE_S_TRAINING_CLASS }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_S_TRAINING_CLASS }o--|| ADEMPIERE_S_TRAINING : "S_TRAINING_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.S_TRAINING_CLASS` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__S_TRAINING_CLASS](../../target/silver/tables/adempiere__s_training_class.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `S_TRAINING_CLASS_ID` | `ADEMPIERE__S_TRAINING_CLASS.S_TRAINING_CLASS_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__S_TRAINING_CLASS.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__S_TRAINING_CLASS.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__S_TRAINING_CLASS.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__S_TRAINING_CLASS.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__S_TRAINING_CLASS.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__S_TRAINING_CLASS.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__S_TRAINING_CLASS.UPDATEDBY` |  |  |
| `S_TRAINING_ID` | `ADEMPIERE__S_TRAINING_CLASS.S_TRAINING_ID` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__S_TRAINING_CLASS.M_PRODUCT_ID` |  |  |
| `STARTDATE` | `ADEMPIERE__S_TRAINING_CLASS.STARTDATE` |  |  |
| `ENDDATE` | `ADEMPIERE__S_TRAINING_CLASS.ENDDATE` |  |  |
| `S_TRAINING_CLASS_UU` | `ADEMPIERE__S_TRAINING_CLASS.S_TRAINING_CLASS_UU` |  |  |
