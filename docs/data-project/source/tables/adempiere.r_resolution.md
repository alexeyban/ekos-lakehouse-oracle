---
title: "ADEMPIERE.R_RESOLUTION"
order: 906
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.3d484d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.R_RESOLUTION

<!-- ekos:manual id="source-adempiere.r_resolution" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `R_RESOLUTION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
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
| 12 | `R_RESOLUTION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.R_REQUEST](../../source/tables/adempiere.r_request.md) | R_RESOLUTION_ID → R_RESOLUTION_ID | RRESOLUTION_RREQUEST |
| ← referenced by | [ADEMPIERE.R_REQUESTACTION](../../source/tables/adempiere.r_requestaction.md) | R_RESOLUTION_ID → R_RESOLUTION_ID | RRESOLUTION_RREQUESTACTION |

```mermaid
erDiagram
  ADEMPIERE_R_RESOLUTION {
    NUMBER R_RESOLUTION_ID PK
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
    VARCHAR2 R_RESOLUTION_UU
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
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_R_REQUEST : "R_REQUESTRELATED_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_R_RESOLUTION : "R_RESOLUTION_ID"
  ADEMPIERE_R_REQUESTACTION }o--|| ADEMPIERE_R_REQUEST : "R_REQUEST_ID"
  ADEMPIERE_R_REQUESTACTION }o--o| ADEMPIERE_R_RESOLUTION : "R_RESOLUTION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.R_RESOLUTION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__R_RESOLUTION](../../target/silver/tables/adempiere__r_resolution.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `R_RESOLUTION_ID` | `ADEMPIERE__R_RESOLUTION.R_RESOLUTION_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__R_RESOLUTION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__R_RESOLUTION.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__R_RESOLUTION.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__R_RESOLUTION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__R_RESOLUTION.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__R_RESOLUTION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__R_RESOLUTION.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__R_RESOLUTION.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__R_RESOLUTION.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__R_RESOLUTION.HELP` |  |  |
| `R_RESOLUTION_UU` | `ADEMPIERE__R_RESOLUTION.R_RESOLUTION_UU` |  |  |
