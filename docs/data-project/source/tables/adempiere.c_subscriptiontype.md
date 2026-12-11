---
title: "ADEMPIERE.C_SUBSCRIPTIONTYPE"
order: 614
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0e8461
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_SUBSCRIPTIONTYPE

<!-- ekos:manual id="source-adempiere.c_subscriptiontype" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_SUBSCRIPTIONTYPE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 9 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 10 | `FREQUENCYTYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 11 | `FREQUENCY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `AD_ORG_ID` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 13 | `C_SUBSCRIPTIONTYPE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.C_SUBSCRIPTION](../../source/tables/adempiere.c_subscription.md) | C_SUBSCRIPTIONTYPE_ID → C_SUBSCRIPTIONTYPE_ID | CSUBSCRTYPE_CSUBSCRIPTION |
| ← referenced by | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | C_SUBSCRIPTIONTYPE_ID → C_SUBSCRIPTIONTYPE_ID | CSUBSCRIPTIONTYPE_MPRODUCT |

```mermaid
erDiagram
  ADEMPIERE_C_SUBSCRIPTIONTYPE {
    NUMBER C_SUBSCRIPTIONTYPE_ID PK
    NUMBER AD_CLIENT_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    CHAR FREQUENCYTYPE
    NUMBER FREQUENCY
    NUMBER AD_ORG_ID
    VARCHAR2 C_SUBSCRIPTIONTYPE_UU
  }
  ADEMPIERE_C_SUBSCRIPTION {
    NUMBER C_SUBSCRIPTION_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_SUBSCRIPTIONTYPE_ID FK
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
  ADEMPIERE_C_SUBSCRIPTION }o--|| ADEMPIERE_C_SUBSCRIPTIONTYPE : "C_SUBSCRIPTIONTYPE_ID"
  ADEMPIERE_C_SUBSCRIPTION }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_C_SUBSCRIPTIONTYPE : "C_SUBSCRIPTIONTYPE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_SUBSCRIPTIONTYPE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_SUBSCRIPTIONTYPE](../../target/silver/tables/adempiere__c_subscriptiontype.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_SUBSCRIPTIONTYPE_ID` | `ADEMPIERE__C_SUBSCRIPTIONTYPE.C_SUBSCRIPTIONTYPE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_SUBSCRIPTIONTYPE.AD_CLIENT_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_SUBSCRIPTIONTYPE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_SUBSCRIPTIONTYPE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_SUBSCRIPTIONTYPE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_SUBSCRIPTIONTYPE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_SUBSCRIPTIONTYPE.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_SUBSCRIPTIONTYPE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_SUBSCRIPTIONTYPE.DESCRIPTION` |  |  |
| `FREQUENCYTYPE` | `ADEMPIERE__C_SUBSCRIPTIONTYPE.FREQUENCYTYPE` |  |  |
| `FREQUENCY` | `ADEMPIERE__C_SUBSCRIPTIONTYPE.FREQUENCY` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_SUBSCRIPTIONTYPE.AD_ORG_ID` |  |  |
| `C_SUBSCRIPTIONTYPE_UU` | `ADEMPIERE__C_SUBSCRIPTIONTYPE.C_SUBSCRIPTIONTYPE_UU` |  |  |
