---
title: "ADEMPIERE.C_REVENUERECOGNITION"
order: 593
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.85c9c6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_REVENUERECOGNITION

<!-- ekos:manual id="source-adempiere.c_revenuerecognition" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_REVENUERECOGNITION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `ISTIMEBASED` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 12 | `RECOGNITIONFREQUENCY` | `CHAR(1)` | null |  |  |  |  |  |  |
| 13 | `NOMONTHS` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 14 | `C_REVENUERECOGNITION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 15 | `FIXEDRECOGDAY` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.C_REVENUERECOGNITION_PLAN](../../source/tables/adempiere.c_revenuerecognition_plan.md) | C_REVENUERECOGNITION_ID → C_REVENUERECOGNITION_ID | CREVENUERECOGNITION_PLAN |
| ← referenced by | [ADEMPIERE.C_REVENUERECOG_SERVICE](../../source/tables/adempiere.c_revenuerecog_service.md) | C_REVENUERECOGNITION_ID → C_REVENUERECOGNITION_ID | CREVENUERECOGNITION_CREVENUERE |
| ← referenced by | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | C_REVENUERECOGNITION_ID → C_REVENUERECOGNITION_ID | CREVRECOGNITION_MPRODUCT |

```mermaid
erDiagram
  ADEMPIERE_C_REVENUERECOGNITION {
    NUMBER C_REVENUERECOGNITION_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    CHAR ISTIMEBASED
    CHAR RECOGNITIONFREQUENCY
    NUMBER NOMONTHS
    VARCHAR2 C_REVENUERECOGNITION_UU
    NUMBER FIXEDRECOGDAY
  }
  ADEMPIERE_C_REVENUERECOGNITION_PLAN {
    NUMBER C_REVENUERECOGNITION_PLAN_ID PK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER C_REVENUERECOGNITION_ID FK
    NUMBER C_INVOICELINE_ID FK
    NUMBER UNEARNEDREVENUE_ACCT FK
    NUMBER P_REVENUE_ACCT FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_C_REVENUERECOG_SERVICE {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER C_REVENUERECOGNITION_ID FK
    NUMBER C_REVENUERECOG_SERVICE_ID PK
    NUMBER UPDATEDBY FK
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
  ADEMPIERE_C_REVENUERECOGNITION_PLAN }o--|| ADEMPIERE_C_REVENUERECOGNITION : "C_REVENUERECOGNITION_ID"
  ADEMPIERE_C_REVENUERECOG_SERVICE }o--|| ADEMPIERE_C_REVENUERECOGNITION : "C_REVENUERECOGNITION_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_C_REVENUERECOGNITION : "C_REVENUERECOGNITION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_REVENUERECOGNITION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_REVENUERECOGNITION](../../target/silver/tables/adempiere__c_revenuerecognition.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_REVENUERECOGNITION_ID` | `ADEMPIERE__C_REVENUERECOGNITION.C_REVENUERECOGNITION_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_REVENUERECOGNITION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_REVENUERECOGNITION.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_REVENUERECOGNITION.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_REVENUERECOGNITION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_REVENUERECOGNITION.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_REVENUERECOGNITION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_REVENUERECOGNITION.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_REVENUERECOGNITION.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_REVENUERECOGNITION.DESCRIPTION` |  |  |
| `ISTIMEBASED` | `ADEMPIERE__C_REVENUERECOGNITION.ISTIMEBASED` |  |  |
| `RECOGNITIONFREQUENCY` | `ADEMPIERE__C_REVENUERECOGNITION.RECOGNITIONFREQUENCY` |  |  |
| `NOMONTHS` | `ADEMPIERE__C_REVENUERECOGNITION.NOMONTHS` |  |  |
| `C_REVENUERECOGNITION_UU` | `ADEMPIERE__C_REVENUERECOGNITION.C_REVENUERECOGNITION_UU` |  |  |
| `FIXEDRECOGDAY` | `ADEMPIERE__C_REVENUERECOGNITION.FIXEDRECOGDAY` |  |  |
