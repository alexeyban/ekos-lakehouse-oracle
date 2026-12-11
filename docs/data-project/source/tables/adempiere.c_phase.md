---
title: "ADEMPIERE.C_PHASE"
order: 573
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a16418
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_PHASE

<!-- ekos:manual id="source-adempiere.c_phase" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `SEQNO` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `C_PROJECTTYPE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_PROJECTTYPE.C_PROJECTTYPE_ID](../../source/tables/adempiere.c_projecttype.md) |  |  |  |
| 13 | `STANDARDQTY` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 14 | `C_PHASE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 15 | `M_PRODUCT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 16 | `C_PHASE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_PROJECTTYPE](../../source/tables/adempiere.c_projecttype.md) | C_PROJECTTYPE_ID → C_PROJECTTYPE_ID | CPROJECTTYPE_CPHASE |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_CPHASE |
| ← referenced by | [ADEMPIERE.C_CYCLEPHASE](../../source/tables/adempiere.c_cyclephase.md) | C_PHASE_ID → C_PHASE_ID | CPHASE_CCYCLEPHASE |
| ← referenced by | [ADEMPIERE.C_PROJECT](../../source/tables/adempiere.c_project.md) | C_PHASE_ID → C_PHASE_ID | CPHASE_CPROJECT |
| ← referenced by | [ADEMPIERE.C_PROJECTPHASE](../../source/tables/adempiere.c_projectphase.md) | C_PHASE_ID → C_PHASE_ID | CPHASE_CPROJECTPHASE |
| ← referenced by | [ADEMPIERE.C_TASK](../../source/tables/adempiere.c_task.md) | C_PHASE_ID → C_PHASE_ID | CPHASE_CTASK |

```mermaid
erDiagram
  ADEMPIERE_C_PHASE {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER SEQNO
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    NUMBER C_PROJECTTYPE_ID FK
    NUMBER STANDARDQTY
    NUMBER C_PHASE_ID PK
    NUMBER M_PRODUCT_ID FK
    VARCHAR2 C_PHASE_UU
  }
  ADEMPIERE_C_PROJECTTYPE {
    NUMBER C_PROJECTTYPE_ID PK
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
  ADEMPIERE_C_CYCLEPHASE {
    NUMBER C_CYCLESTEP_ID PK,FK
    NUMBER C_PHASE_ID PK,FK
  }
  ADEMPIERE_C_PROJECT {
    NUMBER C_PROJECT_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER M_PRICELIST_VERSION_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_PROJECTTYPE_ID FK
    NUMBER C_PHASE_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER C_BPARTNERSR_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_ACTIVITY_ID FK
  }
  ADEMPIERE_C_PROJECTPHASE {
    NUMBER C_PROJECT_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_PHASE_ID FK
    NUMBER C_PROJECTPHASE_ID PK
  }
  ADEMPIERE_C_TASK {
    NUMBER C_TASK_ID PK
    NUMBER C_PHASE_ID FK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_C_PHASE }o--|| ADEMPIERE_C_PROJECTTYPE : "C_PROJECTTYPE_ID"
  ADEMPIERE_C_PHASE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_CYCLEPHASE }o--|| ADEMPIERE_C_PHASE : "C_PHASE_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_C_PHASE : "C_PHASE_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_C_PROJECTTYPE : "C_PROJECTTYPE_ID"
  ADEMPIERE_C_PROJECTPHASE }o--o| ADEMPIERE_C_PHASE : "C_PHASE_ID"
  ADEMPIERE_C_PROJECTPHASE }o--|| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_C_PROJECTPHASE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_TASK }o--|| ADEMPIERE_C_PHASE : "C_PHASE_ID"
  ADEMPIERE_C_TASK }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_PHASE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_PHASE](../../target/silver/tables/adempiere__c_phase.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__C_PHASE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_PHASE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_PHASE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_PHASE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_PHASE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_PHASE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_PHASE.UPDATEDBY` |  |  |
| `SEQNO` | `ADEMPIERE__C_PHASE.SEQNO` |  |  |
| `NAME` | `ADEMPIERE__C_PHASE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_PHASE.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__C_PHASE.HELP` |  |  |
| `C_PROJECTTYPE_ID` | `ADEMPIERE__C_PHASE.C_PROJECTTYPE_ID` |  |  |
| `STANDARDQTY` | `ADEMPIERE__C_PHASE.STANDARDQTY` |  |  |
| `C_PHASE_ID` | `ADEMPIERE__C_PHASE.C_PHASE_ID` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__C_PHASE.M_PRODUCT_ID` |  |  |
| `C_PHASE_UU` | `ADEMPIERE__C_PHASE.C_PHASE_UU` |  |  |
