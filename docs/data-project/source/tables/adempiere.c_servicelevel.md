---
title: "ADEMPIERE.C_SERVICELEVEL"
order: 610
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.987d1f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_SERVICELEVEL

<!-- ekos:manual id="source-adempiere.c_servicelevel" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_SERVICELEVEL_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `M_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `SERVICELEVELPROVIDED` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 12 | `SERVICELEVELINVOICED` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 13 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 14 | `PROCESSED` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 15 | `C_REVENUERECOGNITION_PLAN_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_REVENUERECOGNITION_PLAN.C_REVENUERECOGNITION_PLAN_ID](../../source/tables/adempiere.c_revenuerecognition_plan.md) |  |  |  |
| 16 | `C_SERVICELEVEL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_REVENUERECOGNITION_PLAN](../../source/tables/adempiere.c_revenuerecognition_plan.md) | C_REVENUERECOGNITION_PLAN_ID → C_REVENUERECOGNITION_PLAN_ID | CREVRECPLAN_CSERVICELEVEL |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_CSERVICELEVEL |
| ← referenced by | [ADEMPIERE.C_SERVICELEVELLINE](../../source/tables/adempiere.c_servicelevelline.md) | C_SERVICELEVEL_ID → C_SERVICELEVEL_ID | CSERVICELEVEL_LINE |

```mermaid
erDiagram
  ADEMPIERE_C_SERVICELEVEL {
    NUMBER C_SERVICELEVEL_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER M_PRODUCT_ID FK
    VARCHAR2 DESCRIPTION
    NUMBER SERVICELEVELPROVIDED
    NUMBER SERVICELEVELINVOICED
    CHAR PROCESSING
    CHAR PROCESSED
    NUMBER C_REVENUERECOGNITION_PLAN_ID FK
    VARCHAR2 C_SERVICELEVEL_UU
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
  ADEMPIERE_C_SERVICELEVELLINE {
    NUMBER C_SERVICELEVELLINE_ID PK
    NUMBER C_SERVICELEVEL_ID FK
  }
  ADEMPIERE_C_SERVICELEVEL }o--|| ADEMPIERE_C_REVENUERECOGNITION_PLAN : "C_REVENUERECOGNITION_PLAN_ID"
  ADEMPIERE_C_SERVICELEVEL }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_SERVICELEVELLINE }o--|| ADEMPIERE_C_SERVICELEVEL : "C_SERVICELEVEL_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_SERVICELEVEL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_SERVICELEVEL](../../target/silver/tables/adempiere__c_servicelevel.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_SERVICELEVEL_ID` | `ADEMPIERE__C_SERVICELEVEL.C_SERVICELEVEL_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_SERVICELEVEL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_SERVICELEVEL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_SERVICELEVEL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_SERVICELEVEL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_SERVICELEVEL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_SERVICELEVEL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_SERVICELEVEL.UPDATEDBY` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__C_SERVICELEVEL.M_PRODUCT_ID` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_SERVICELEVEL.DESCRIPTION` |  |  |
| `SERVICELEVELPROVIDED` | `ADEMPIERE__C_SERVICELEVEL.SERVICELEVELPROVIDED` |  |  |
| `SERVICELEVELINVOICED` | `ADEMPIERE__C_SERVICELEVEL.SERVICELEVELINVOICED` |  |  |
| `PROCESSING` | `ADEMPIERE__C_SERVICELEVEL.PROCESSING` |  |  |
| `PROCESSED` | `ADEMPIERE__C_SERVICELEVEL.PROCESSED` |  |  |
| `C_REVENUERECOGNITION_PLAN_ID` | `ADEMPIERE__C_SERVICELEVEL.C_REVENUERECOGNITION_PLAN_ID` |  |  |
| `C_SERVICELEVEL_UU` | `ADEMPIERE__C_SERVICELEVEL.C_SERVICELEVEL_UU` |  |  |
