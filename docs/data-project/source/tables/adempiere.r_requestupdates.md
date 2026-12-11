---
title: "ADEMPIERE.R_REQUESTUPDATES"
order: 905
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.5dbc12
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.R_REQUESTUPDATES

<!-- ekos:manual id="source-adempiere.r_requestupdates" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_USER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 2 | `R_REQUEST_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.R_REQUEST.R_REQUEST_ID](../../source/tables/adempiere.r_request.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `ISSELFSERVICE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  | Was entered and/or can be edited by user via Self Service |
| 11 | `R_REQUESTUPDATES_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_RREQUESTUPDATES |
| → references | [ADEMPIERE.R_REQUEST](../../source/tables/adempiere.r_request.md) | R_REQUEST_ID → R_REQUEST_ID | RREQUEST_RRUPDATES |

```mermaid
erDiagram
  ADEMPIERE_R_REQUESTUPDATES {
    NUMBER AD_USER_ID PK,FK
    NUMBER R_REQUEST_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR ISSELFSERVICE "Was entered and/or can be edited by user via Self Service"
    VARCHAR2 R_REQUESTUPDATES_UU
  }
  ADEMPIERE_AD_USER {
    NUMBER AD_USER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_GREETING_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_JOB_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER SALESREP_ID FK
    NUMBER BP_LOCATION_ID FK
    NUMBER R_DEFAULTMAILTEXT_ID FK
    NUMBER AD_IMAGE_ID FK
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
  ADEMPIERE_R_REQUESTUPDATES }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_R_REQUESTUPDATES }o--|| ADEMPIERE_R_REQUEST : "R_REQUEST_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_R_REQUEST }o--|| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_R_REQUEST : "R_REQUESTRELATED_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.R_REQUESTUPDATES` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__R_REQUESTUPDATES](../../target/silver/tables/adempiere__r_requestupdates.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_USER_ID` | `ADEMPIERE__R_REQUESTUPDATES.AD_USER_ID` |  |  |
| `R_REQUEST_ID` | `ADEMPIERE__R_REQUESTUPDATES.R_REQUEST_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__R_REQUESTUPDATES.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__R_REQUESTUPDATES.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__R_REQUESTUPDATES.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__R_REQUESTUPDATES.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__R_REQUESTUPDATES.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__R_REQUESTUPDATES.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__R_REQUESTUPDATES.UPDATEDBY` |  |  |
| `ISSELFSERVICE` | `ADEMPIERE__R_REQUESTUPDATES.ISSELFSERVICE` |  |  |
| `R_REQUESTUPDATES_UU` | `ADEMPIERE__R_REQUESTUPDATES.R_REQUESTUPDATES_UU` |  |  |
