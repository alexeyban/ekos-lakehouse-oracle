---
title: "ADEMPIERE.R_GROUP"
order: 886
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e7871a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.R_GROUP

<!-- ekos:manual id="source-adempiere.r_group" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `R_GROUP_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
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
| 12 | `M_BOM_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_BOM.M_BOM_ID](../../source/tables/adempiere.m_bom.md) |  |  |  |
| 13 | `M_CHANGENOTICE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_CHANGENOTICE.M_CHANGENOTICE_ID](../../source/tables/adempiere.m_changenotice.md) |  |  |  |
| 14 | `PP_PRODUCT_BOM_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.PP_PRODUCT_BOM.PP_PRODUCT_BOM_ID](../../source/tables/adempiere.pp_product_bom.md) |  |  |  |
| 15 | `R_GROUP_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_BOM](../../source/tables/adempiere.m_bom.md) | M_BOM_ID → M_BOM_ID | MBOM_RGROUP |
| → references | [ADEMPIERE.M_CHANGENOTICE](../../source/tables/adempiere.m_changenotice.md) | M_CHANGENOTICE_ID → M_CHANGENOTICE_ID | MCHANGENOTICE_RGROUP |
| → references | [ADEMPIERE.PP_PRODUCT_BOM](../../source/tables/adempiere.pp_product_bom.md) | PP_PRODUCT_BOM_ID → PP_PRODUCT_BOM_ID | PPPRODUCTBOM_RGROUP |
| ← referenced by | [ADEMPIERE.R_GROUPUPDATES](../../source/tables/adempiere.r_groupupdates.md) | R_GROUP_ID → R_GROUP_ID | RGROUP_RGROUPUPDATES |
| ← referenced by | [ADEMPIERE.R_REQUEST](../../source/tables/adempiere.r_request.md) | R_GROUP_ID → R_GROUP_ID | RGROUP_RREQUEST |
| ← referenced by | [ADEMPIERE.R_REQUESTACTION](../../source/tables/adempiere.r_requestaction.md) | R_GROUP_ID → R_GROUP_ID | RGROUP_RREQUESTACTION |

```mermaid
erDiagram
  ADEMPIERE_R_GROUP {
    NUMBER R_GROUP_ID PK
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
    NUMBER M_BOM_ID FK
    NUMBER M_CHANGENOTICE_ID FK
    NUMBER PP_PRODUCT_BOM_ID FK
    VARCHAR2 R_GROUP_UU
  }
  ADEMPIERE_M_BOM {
    NUMBER M_BOM_ID PK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_CHANGENOTICE_ID FK
  }
  ADEMPIERE_M_CHANGENOTICE {
    NUMBER M_CHANGENOTICE_ID PK
  }
  ADEMPIERE_PP_PRODUCT_BOM {
    NUMBER M_CHANGENOTICE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER PP_PRODUCT_BOM_ID PK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER C_UOM_ID FK
  }
  ADEMPIERE_R_GROUPUPDATES {
    NUMBER AD_USER_ID PK,FK
    NUMBER R_GROUP_ID PK,FK
  }
  ADEMPIERE_R_REQUEST {
    NUMBER R_REQUEST_ID PK
    NUMBER R_REQUESTTYPE_ID FK
    NUMBER R_GROUP_ID FK
    NUMBER R_CATEGORY_ID FK
    NUMBER R_STATUS_ID FK
    NUMBER R_RESOLUTION_ID FK
    NUMBER R_REQUESTRELATED_ID FK
    NUMBER SALESREP_ID FK
    NUMBER AD_ROLE_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER C_PAYMENT_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER A_ASSET_ID FK
    NUMBER M_INOUT_ID FK
    NUMBER M_RMA_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER R_MAILTEXT_ID FK
    NUMBER R_STANDARDRESPONSE_ID FK
    NUMBER M_PRODUCTSPENT_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_INVOICEREQUEST_ID FK
    NUMBER M_CHANGEREQUEST_ID FK
    NUMBER M_FIXCHANGENOTICE_ID FK
  }
  ADEMPIERE_R_REQUESTACTION {
    NUMBER R_REQUESTACTION_ID PK
    NUMBER R_REQUEST_ID FK
    NUMBER R_GROUP_ID FK
    NUMBER R_CATEGORY_ID FK
    NUMBER R_STATUS_ID FK
    NUMBER R_RESOLUTION_ID FK
    NUMBER SALESREP_ID FK
    NUMBER AD_ROLE_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER C_PAYMENT_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER R_REQUESTTYPE_ID FK
    NUMBER A_ASSET_ID FK
    NUMBER M_INOUT_ID FK
    NUMBER M_RMA_ID FK
    NUMBER M_PRODUCTSPENT_ID FK
  }
  ADEMPIERE_R_GROUP }o--o| ADEMPIERE_M_BOM : "M_BOM_ID"
  ADEMPIERE_R_GROUP }o--o| ADEMPIERE_M_CHANGENOTICE : "M_CHANGENOTICE_ID"
  ADEMPIERE_R_GROUP }o--o| ADEMPIERE_PP_PRODUCT_BOM : "PP_PRODUCT_BOM_ID"
  ADEMPIERE_M_BOM }o--o| ADEMPIERE_M_CHANGENOTICE : "M_CHANGENOTICE_ID"
  ADEMPIERE_PP_PRODUCT_BOM }o--o| ADEMPIERE_M_CHANGENOTICE : "M_CHANGENOTICE_ID"
  ADEMPIERE_R_GROUPUPDATES }o--|| ADEMPIERE_R_GROUP : "R_GROUP_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_M_CHANGENOTICE : "M_FIXCHANGENOTICE_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_R_GROUP : "R_GROUP_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_R_REQUEST : "R_REQUESTRELATED_ID"
  ADEMPIERE_R_REQUESTACTION }o--o| ADEMPIERE_R_GROUP : "R_GROUP_ID"
  ADEMPIERE_R_REQUESTACTION }o--|| ADEMPIERE_R_REQUEST : "R_REQUEST_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.R_GROUP` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__R_GROUP](../../target/silver/tables/adempiere__r_group.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `R_GROUP_ID` | `ADEMPIERE__R_GROUP.R_GROUP_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__R_GROUP.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__R_GROUP.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__R_GROUP.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__R_GROUP.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__R_GROUP.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__R_GROUP.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__R_GROUP.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__R_GROUP.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__R_GROUP.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__R_GROUP.HELP` |  |  |
| `M_BOM_ID` | `ADEMPIERE__R_GROUP.M_BOM_ID` |  |  |
| `M_CHANGENOTICE_ID` | `ADEMPIERE__R_GROUP.M_CHANGENOTICE_ID` |  |  |
| `PP_PRODUCT_BOM_ID` | `ADEMPIERE__R_GROUP.PP_PRODUCT_BOM_ID` |  |  |
| `R_GROUP_UU` | `ADEMPIERE__R_GROUP.R_GROUP_UU` |  |  |
