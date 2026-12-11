---
title: "ADEMPIERE.M_OPERATIONRESOURCE"
order: 763
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6ad40d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_OPERATIONRESOURCE

<!-- ekos:manual id="source-adempiere.m_operationresource" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_OPERATIONRESOURCE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `M_PRODUCTOPERATION_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRODUCTOPERATION.M_PRODUCTOPERATION_ID](../../source/tables/adempiere.m_productoperation.md) |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 12 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 13 | `A_ASSET_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.A_ASSET.A_ASSET_ID](../../source/tables/adempiere.a_asset.md) |  |  |  |
| 14 | `C_JOB_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_JOB.C_JOB_ID](../../source/tables/adempiere.c_job.md) |  |  |  |
| 15 | `SETUPTIME` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 16 | `UNITRUNTIME` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 17 | `TEARDOWNTIME` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 18 | `M_OPERATIONRESOURCE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.A_ASSET](../../source/tables/adempiere.a_asset.md) | A_ASSET_ID → A_ASSET_ID | AASSET_MOPERATIONRESOURCE |
| → references | [ADEMPIERE.C_JOB](../../source/tables/adempiere.c_job.md) | C_JOB_ID → C_JOB_ID | CJOB_MOPERATIONRESOURCE |
| → references | [ADEMPIERE.M_PRODUCTOPERATION](../../source/tables/adempiere.m_productoperation.md) | M_PRODUCTOPERATION_ID → M_PRODUCTOPERATION_ID | MPRODUCTOP_MOPRESOURCE |

```mermaid
erDiagram
  ADEMPIERE_M_OPERATIONRESOURCE {
    NUMBER M_OPERATIONRESOURCE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER M_PRODUCTOPERATION_ID FK
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    NUMBER A_ASSET_ID FK
    NUMBER C_JOB_ID FK
    NUMBER SETUPTIME
    NUMBER UNITRUNTIME
    NUMBER TEARDOWNTIME
    VARCHAR2 M_OPERATIONRESOURCE_UU
  }
  ADEMPIERE_A_ASSET {
    NUMBER A_ASSET_ID PK
    NUMBER A_ASSET_GROUP_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER AD_USER_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_BPARTNERSR_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER LEASE_BPARTNER_ID FK
    NUMBER A_PARENT_ASSET_ID FK
    NUMBER A_ASSET_CLASS_ID FK
    NUMBER A_ASSET_TYPE_ID FK
    NUMBER C_ACTIVITY_ID FK
  }
  ADEMPIERE_C_JOB {
    NUMBER C_JOB_ID PK
    NUMBER C_JOBCATEGORY_ID FK
  }
  ADEMPIERE_M_PRODUCTOPERATION {
    NUMBER M_PRODUCTOPERATION_ID PK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_M_OPERATIONRESOURCE }o--o| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_M_OPERATIONRESOURCE }o--o| ADEMPIERE_C_JOB : "C_JOB_ID"
  ADEMPIERE_M_OPERATIONRESOURCE }o--|| ADEMPIERE_M_PRODUCTOPERATION : "M_PRODUCTOPERATION_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_A_ASSET : "A_PARENT_ASSET_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_OPERATIONRESOURCE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_OPERATIONRESOURCE](../../target/silver/tables/adempiere__m_operationresource.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_OPERATIONRESOURCE_ID` | `ADEMPIERE__M_OPERATIONRESOURCE.M_OPERATIONRESOURCE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_OPERATIONRESOURCE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_OPERATIONRESOURCE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_OPERATIONRESOURCE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_OPERATIONRESOURCE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_OPERATIONRESOURCE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_OPERATIONRESOURCE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_OPERATIONRESOURCE.UPDATEDBY` |  |  |
| `M_PRODUCTOPERATION_ID` | `ADEMPIERE__M_OPERATIONRESOURCE.M_PRODUCTOPERATION_ID` |  |  |
| `NAME` | `ADEMPIERE__M_OPERATIONRESOURCE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_OPERATIONRESOURCE.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__M_OPERATIONRESOURCE.HELP` |  |  |
| `A_ASSET_ID` | `ADEMPIERE__M_OPERATIONRESOURCE.A_ASSET_ID` |  |  |
| `C_JOB_ID` | `ADEMPIERE__M_OPERATIONRESOURCE.C_JOB_ID` |  |  |
| `SETUPTIME` | `ADEMPIERE__M_OPERATIONRESOURCE.SETUPTIME` |  |  |
| `UNITRUNTIME` | `ADEMPIERE__M_OPERATIONRESOURCE.UNITRUNTIME` |  |  |
| `TEARDOWNTIME` | `ADEMPIERE__M_OPERATIONRESOURCE.TEARDOWNTIME` |  |  |
| `M_OPERATIONRESOURCE_UU` | `ADEMPIERE__M_OPERATIONRESOURCE.M_OPERATIONRESOURCE_UU` |  |  |
