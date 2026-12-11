---
title: "ADEMPIERE.B_TOPICTYPE"
order: 407
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a93c4c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.B_TOPICTYPE

<!-- ekos:manual id="source-adempiere.b_topictype" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `B_TOPICTYPE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `M_PRICELIST_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRICELIST.M_PRICELIST_ID](../../source/tables/adempiere.m_pricelist.md) |  |  |  |
| 13 | `M_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 14 | `AUCTIONTYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 15 | `M_PRODUCTMEMBER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 16 | `B_TOPICTYPE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_PRICELIST](../../source/tables/adempiere.m_pricelist.md) | M_PRICELIST_ID → M_PRICELIST_ID | MPRICELIST_BTOPICTYPE |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_BTOPICTYPE |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCTMEMBER_ID → M_PRODUCT_ID | MPRODUCT_BTOPICTYPEMEMBER |
| ← referenced by | [ADEMPIERE.B_TOPIC](../../source/tables/adempiere.b_topic.md) | B_TOPICTYPE_ID → B_TOPICTYPE_ID | BTOPICTYPE_BTOPIC |
| ← referenced by | [ADEMPIERE.B_TOPICCATEGORY](../../source/tables/adempiere.b_topiccategory.md) | B_TOPICTYPE_ID → B_TOPICTYPE_ID | BTOPICTYPE_BTOPICCATEGORY |

```mermaid
erDiagram
  ADEMPIERE_B_TOPICTYPE {
    NUMBER B_TOPICTYPE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    NUMBER M_PRICELIST_ID FK
    NUMBER M_PRODUCT_ID FK
    CHAR AUCTIONTYPE
    NUMBER M_PRODUCTMEMBER_ID FK
    VARCHAR2 B_TOPICTYPE_UU
  }
  ADEMPIERE_M_PRICELIST {
    NUMBER M_PRICELIST_ID PK
    NUMBER BASEPRICELIST_ID FK
    NUMBER C_CURRENCY_ID FK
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
  ADEMPIERE_B_TOPIC {
    NUMBER B_TOPIC_ID PK
    NUMBER B_TOPICTYPE_ID FK
    NUMBER B_TOPICCATEGORY_ID FK
  }
  ADEMPIERE_B_TOPICCATEGORY {
    NUMBER B_TOPICCATEGORY_ID PK
    NUMBER B_TOPICTYPE_ID FK
  }
  ADEMPIERE_B_TOPICTYPE }o--|| ADEMPIERE_M_PRICELIST : "M_PRICELIST_ID"
  ADEMPIERE_B_TOPICTYPE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_B_TOPICTYPE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCTMEMBER_ID"
  ADEMPIERE_M_PRICELIST }o--o| ADEMPIERE_M_PRICELIST : "BASEPRICELIST_ID"
  ADEMPIERE_B_TOPIC }o--|| ADEMPIERE_B_TOPICCATEGORY : "B_TOPICCATEGORY_ID"
  ADEMPIERE_B_TOPIC }o--|| ADEMPIERE_B_TOPICTYPE : "B_TOPICTYPE_ID"
  ADEMPIERE_B_TOPICCATEGORY }o--|| ADEMPIERE_B_TOPICTYPE : "B_TOPICTYPE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.B_TOPICTYPE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__B_TOPICTYPE](../../target/silver/tables/adempiere__b_topictype.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `B_TOPICTYPE_ID` | `ADEMPIERE__B_TOPICTYPE.B_TOPICTYPE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__B_TOPICTYPE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__B_TOPICTYPE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__B_TOPICTYPE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__B_TOPICTYPE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__B_TOPICTYPE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__B_TOPICTYPE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__B_TOPICTYPE.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__B_TOPICTYPE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__B_TOPICTYPE.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__B_TOPICTYPE.HELP` |  |  |
| `M_PRICELIST_ID` | `ADEMPIERE__B_TOPICTYPE.M_PRICELIST_ID` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__B_TOPICTYPE.M_PRODUCT_ID` |  |  |
| `AUCTIONTYPE` | `ADEMPIERE__B_TOPICTYPE.AUCTIONTYPE` |  |  |
| `M_PRODUCTMEMBER_ID` | `ADEMPIERE__B_TOPICTYPE.M_PRODUCTMEMBER_ID` |  |  |
| `B_TOPICTYPE_UU` | `ADEMPIERE__B_TOPICTYPE.B_TOPICTYPE_UU` |  |  |
