---
title: "ADEMPIERE.C_TAXCATEGORY"
order: 619
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.8e20f2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_TAXCATEGORY

<!-- ekos:manual id="source-adempiere.c_taxcategory" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_TAXCATEGORY_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `COMMODITYCODE` | `VARCHAR2(20 CHAR)` | null |  |  |  |  |  |  |
| 12 | `ISDEFAULT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `C_TAXCATEGORY_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.C_CHARGE](../../source/tables/adempiere.c_charge.md) | C_TAXCATEGORY_ID → C_TAXCATEGORY_ID | CTAXCATEGORY_CCHARGE |
| ← referenced by | [ADEMPIERE.C_TAX](../../source/tables/adempiere.c_tax.md) | C_TAXCATEGORY_ID → C_TAXCATEGORY_ID | CTAXCATEGORY_CTAX |
| ← referenced by | [ADEMPIERE.C_TAXCATEGORY_TRL](../../source/tables/adempiere.c_taxcategory_trl.md) | C_TAXCATEGORY_ID → C_TAXCATEGORY_ID | CTAXCATEGORY_TRL |
| ← referenced by | [ADEMPIERE.C_TAXDEFINITION](../../source/tables/adempiere.c_taxdefinition.md) | C_TAXCATEGORY_ID → C_TAXCATEGORY_ID | CTAXCATEGORY_CTAXDEFINITION |
| ← referenced by | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | C_TAXCATEGORY_ID → C_TAXCATEGORY_ID | CTAXCATEGORY_MPRODUCT |
| ← referenced by | [ADEMPIERE.S_EXPENSETYPE](../../source/tables/adempiere.s_expensetype.md) | C_TAXCATEGORY_ID → C_TAXCATEGORY_ID | CTAXCATEGORY_SEXPENSETYPE |
| ← referenced by | [ADEMPIERE.S_RESOURCETYPE](../../source/tables/adempiere.s_resourcetype.md) | C_TAXCATEGORY_ID → C_TAXCATEGORY_ID | CTAXCATEGORY_SRESOURCETYPE |
| ← referenced by | [ADEMPIERE.S_TRAINING](../../source/tables/adempiere.s_training.md) | C_TAXCATEGORY_ID → C_TAXCATEGORY_ID | CTAXCATEGORY_STRAINING |

```mermaid
erDiagram
  ADEMPIERE_C_TAXCATEGORY {
    NUMBER C_TAXCATEGORY_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 COMMODITYCODE
    CHAR ISDEFAULT
    VARCHAR2 C_TAXCATEGORY_UU
  }
  ADEMPIERE_C_CHARGE {
    NUMBER C_CHARGE_ID PK
    NUMBER C_TAXCATEGORY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CHARGETYPE_ID FK
  }
  ADEMPIERE_C_TAX {
    NUMBER C_TAX_ID PK
    NUMBER PARENT_TAX_ID FK
    NUMBER C_COUNTRY_ID FK
    NUMBER C_REGION_ID FK
    NUMBER TO_COUNTRY_ID FK
    NUMBER TO_REGION_ID FK
    NUMBER C_TAXCATEGORY_ID FK
    NUMBER AD_RULE_ID FK
    NUMBER C_TAXPROVIDER_ID FK
    NUMBER C_COUNTRYGROUPFROM_ID FK
    NUMBER C_COUNTRYGROUPTO_ID FK
  }
  ADEMPIERE_C_TAXCATEGORY_TRL {
    NUMBER C_TAXCATEGORY_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
  }
  ADEMPIERE_C_TAXDEFINITION {
    NUMBER C_BP_GROUP_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_TAXBASE_ID FK
    NUMBER C_TAXCATEGORY_ID FK
    NUMBER C_TAXDEFINITION_ID PK
    NUMBER C_TAXGROUP_ID FK
    NUMBER C_TAXTYPE_ID FK
    NUMBER C_TAX_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER AD_ORGTYPE_ID FK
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
  ADEMPIERE_S_EXPENSETYPE {
    NUMBER S_EXPENSETYPE_ID PK
    NUMBER C_UOM_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
    NUMBER C_TAXCATEGORY_ID FK
  }
  ADEMPIERE_S_RESOURCETYPE {
    NUMBER S_RESOURCETYPE_ID PK
    NUMBER C_UOM_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
    NUMBER C_TAXCATEGORY_ID FK
  }
  ADEMPIERE_S_TRAINING {
    NUMBER S_TRAINING_ID PK
    NUMBER M_PRODUCT_CATEGORY_ID FK
    NUMBER C_TAXCATEGORY_ID FK
    NUMBER C_UOM_ID FK
  }
  ADEMPIERE_C_CHARGE }o--o| ADEMPIERE_C_TAXCATEGORY : "C_TAXCATEGORY_ID"
  ADEMPIERE_C_TAX }o--|| ADEMPIERE_C_TAXCATEGORY : "C_TAXCATEGORY_ID"
  ADEMPIERE_C_TAX }o--o| ADEMPIERE_C_TAX : "PARENT_TAX_ID"
  ADEMPIERE_C_TAXCATEGORY_TRL }o--|| ADEMPIERE_C_TAXCATEGORY : "C_TAXCATEGORY_ID"
  ADEMPIERE_C_TAXDEFINITION }o--o| ADEMPIERE_C_TAXCATEGORY : "C_TAXCATEGORY_ID"
  ADEMPIERE_C_TAXDEFINITION }o--o| ADEMPIERE_C_TAX : "C_TAX_ID"
  ADEMPIERE_C_TAXDEFINITION }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_PRODUCT }o--|| ADEMPIERE_C_TAXCATEGORY : "C_TAXCATEGORY_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_S_EXPENSETYPE : "S_EXPENSETYPE_ID"
  ADEMPIERE_S_EXPENSETYPE }o--|| ADEMPIERE_C_TAXCATEGORY : "C_TAXCATEGORY_ID"
  ADEMPIERE_S_RESOURCETYPE }o--|| ADEMPIERE_C_TAXCATEGORY : "C_TAXCATEGORY_ID"
  ADEMPIERE_S_TRAINING }o--|| ADEMPIERE_C_TAXCATEGORY : "C_TAXCATEGORY_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_TAXCATEGORY` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_TAXCATEGORY](../../target/silver/tables/adempiere__c_taxcategory.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_TAXCATEGORY_ID` | `ADEMPIERE__C_TAXCATEGORY.C_TAXCATEGORY_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_TAXCATEGORY.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_TAXCATEGORY.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_TAXCATEGORY.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_TAXCATEGORY.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_TAXCATEGORY.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_TAXCATEGORY.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_TAXCATEGORY.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_TAXCATEGORY.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_TAXCATEGORY.DESCRIPTION` |  |  |
| `COMMODITYCODE` | `ADEMPIERE__C_TAXCATEGORY.COMMODITYCODE` |  |  |
| `ISDEFAULT` | `ADEMPIERE__C_TAXCATEGORY.ISDEFAULT` |  |  |
| `C_TAXCATEGORY_UU` | `ADEMPIERE__C_TAXCATEGORY.C_TAXCATEGORY_UU` |  |  |
