---
title: "ADEMPIERE.C_TASK"
order: 616
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.55177c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_TASK

<!-- ekos:manual id="source-adempiere.c_task" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_TASK_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `SEQNO` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 12 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 13 | `C_PHASE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_PHASE.C_PHASE_ID](../../source/tables/adempiere.c_phase.md) |  |  |  |
| 14 | `M_PRODUCT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 15 | `STANDARDQTY` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 16 | `C_TASK_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_PHASE](../../source/tables/adempiere.c_phase.md) | C_PHASE_ID → C_PHASE_ID | CPHASE_CTASK |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_CTASK |
| ← referenced by | [ADEMPIERE.C_PROJECTTASK](../../source/tables/adempiere.c_projecttask.md) | C_TASK_ID → C_TASK_ID | CTASK_CPROJECTTASK |

```mermaid
erDiagram
  ADEMPIERE_C_TASK {
    NUMBER C_TASK_ID PK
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
    NUMBER C_PHASE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER STANDARDQTY
    VARCHAR2 C_TASK_UU
  }
  ADEMPIERE_C_PHASE {
    NUMBER C_PROJECTTYPE_ID FK
    NUMBER C_PHASE_ID PK
    NUMBER M_PRODUCT_ID FK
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
  ADEMPIERE_C_PROJECTTASK {
    NUMBER C_PROJECTTASK_ID PK
    NUMBER C_TASK_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_PROJECTPHASE_ID FK
  }
  ADEMPIERE_C_TASK }o--|| ADEMPIERE_C_PHASE : "C_PHASE_ID"
  ADEMPIERE_C_TASK }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_PHASE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_PROJECTTASK }o--o| ADEMPIERE_C_TASK : "C_TASK_ID"
  ADEMPIERE_C_PROJECTTASK }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_TASK` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_TASK](../../target/silver/tables/adempiere__c_task.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_TASK_ID` | `ADEMPIERE__C_TASK.C_TASK_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_TASK.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_TASK.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_TASK.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_TASK.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_TASK.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_TASK.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_TASK.UPDATEDBY` |  |  |
| `SEQNO` | `ADEMPIERE__C_TASK.SEQNO` |  |  |
| `NAME` | `ADEMPIERE__C_TASK.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_TASK.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__C_TASK.HELP` |  |  |
| `C_PHASE_ID` | `ADEMPIERE__C_TASK.C_PHASE_ID` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__C_TASK.M_PRODUCT_ID` |  |  |
| `STANDARDQTY` | `ADEMPIERE__C_TASK.STANDARDQTY` |  |  |
| `C_TASK_UU` | `ADEMPIERE__C_TASK.C_TASK_UU` |  |  |
