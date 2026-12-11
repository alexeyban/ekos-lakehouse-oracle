---
title: "ADEMPIERE.M_SUBSTITUTE"
order: 823
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.aaa390
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_SUBSTITUTE

<!-- ekos:manual id="source-adempiere.m_substitute" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 2 | `SUBSTITUTE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 12 | `M_SUBSTITUTE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_SUBSTITUTE |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | SUBSTITUTE_ID → M_PRODUCT_ID | MPRODUCT_SUBSTITUTESUB |
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | M_SUBSTITUTE_CLIENT |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | M_SUBSTITUTE_ORG |

```mermaid
erDiagram
  ADEMPIERE_M_SUBSTITUTE {
    NUMBER M_PRODUCT_ID PK,FK
    NUMBER SUBSTITUTE_ID PK,FK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 M_SUBSTITUTE_UU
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
  ADEMPIERE_AD_CLIENT {
    NUMBER AD_CLIENT_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_PASSWORDRULE_ID FK
  }
  ADEMPIERE_AD_ORG {
    NUMBER AD_ORG_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
  }
  ADEMPIERE_M_SUBSTITUTE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_SUBSTITUTE }o--|| ADEMPIERE_M_PRODUCT : "SUBSTITUTE_ID"
  ADEMPIERE_M_SUBSTITUTE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_SUBSTITUTE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_PRODUCT }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_PRODUCT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_SUBSTITUTE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_SUBSTITUTE](../../target/silver/tables/adempiere__m_substitute.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_PRODUCT_ID` | `ADEMPIERE__M_SUBSTITUTE.M_PRODUCT_ID` |  |  |
| `SUBSTITUTE_ID` | `ADEMPIERE__M_SUBSTITUTE.SUBSTITUTE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_SUBSTITUTE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_SUBSTITUTE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_SUBSTITUTE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_SUBSTITUTE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_SUBSTITUTE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_SUBSTITUTE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_SUBSTITUTE.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__M_SUBSTITUTE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_SUBSTITUTE.DESCRIPTION` |  |  |
| `M_SUBSTITUTE_UU` | `ADEMPIERE__M_SUBSTITUTE.M_SUBSTITUTE_UU` |  |  |
