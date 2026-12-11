---
title: "ADEMPIERE.R_ISSUEKNOWN"
order: 889
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.7ce9a6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.R_ISSUEKNOWN

<!-- ekos:manual id="source-adempiere.r_issueknown" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `R_ISSUEKNOWN_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `ISSUESUMMARY` | `VARCHAR2(255 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `RELEASENO` | `VARCHAR2(10 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `SOURCECLASSNAME` | `VARCHAR2(60 CHAR)` | null |  |  |  |  | nationalid |  |
| 12 | `SOURCEMETHODNAME` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 13 | `LOGGERNAME` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 14 | `LINENO` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 15 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 16 | `ISSUESTATUS` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 17 | `R_ISSUESTATUS_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.R_ISSUESTATUS.R_ISSUESTATUS_ID](../../source/tables/adempiere.r_issuestatus.md) |  |  |  |
| 18 | `R_REQUEST_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.R_REQUEST.R_REQUEST_ID](../../source/tables/adempiere.r_request.md) |  |  |  |
| 19 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 20 | `R_ISSUERECOMMENDATION_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.R_ISSUERECOMMENDATION.R_ISSUERECOMMENDATION_ID](../../source/tables/adempiere.r_issuerecommendation.md) |  |  |  |
| 21 | `R_ISSUEKNOWN_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.R_ISSUERECOMMENDATION](../../source/tables/adempiere.r_issuerecommendation.md) | R_ISSUERECOMMENDATION_ID → R_ISSUERECOMMENDATION_ID | RISSUERECOMMENDATION_RISSUEKNO |
| → references | [ADEMPIERE.R_ISSUESTATUS](../../source/tables/adempiere.r_issuestatus.md) | R_ISSUESTATUS_ID → R_ISSUESTATUS_ID | RISSUESTATUS_RISSUEKNOWN |
| → references | [ADEMPIERE.R_REQUEST](../../source/tables/adempiere.r_request.md) | R_REQUEST_ID → R_REQUEST_ID | RREQUEST_RISSUEKNOWN |
| ← referenced by | [ADEMPIERE.AD_ISSUE](../../source/tables/adempiere.ad_issue.md) | R_ISSUEKNOWN_ID → R_ISSUEKNOWN_ID | RKNOWNISSUE_ADISSUE |

```mermaid
erDiagram
  ADEMPIERE_R_ISSUEKNOWN {
    NUMBER R_ISSUEKNOWN_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 ISSUESUMMARY
    VARCHAR2 RELEASENO
    VARCHAR2 SOURCECLASSNAME
    VARCHAR2 SOURCEMETHODNAME
    VARCHAR2 LOGGERNAME
    NUMBER LINENO
    VARCHAR2 DESCRIPTION
    VARCHAR2 ISSUESTATUS
    NUMBER R_ISSUESTATUS_ID FK
    NUMBER R_REQUEST_ID FK
    CHAR PROCESSING
    NUMBER R_ISSUERECOMMENDATION_ID FK
    VARCHAR2 R_ISSUEKNOWN_UU
  }
  ADEMPIERE_R_ISSUERECOMMENDATION {
    NUMBER R_ISSUERECOMMENDATION_ID PK
  }
  ADEMPIERE_R_ISSUESTATUS {
    NUMBER R_ISSUESTATUS_ID PK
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
  ADEMPIERE_AD_ISSUE {
    NUMBER AD_ISSUE_ID PK
    NUMBER A_ASSET_ID FK
    NUMBER R_REQUEST_ID FK
    NUMBER R_ISSUEKNOWN_ID FK
    NUMBER R_ISSUEPROJECT_ID FK
    NUMBER R_ISSUEUSER_ID FK
    NUMBER R_ISSUESYSTEM_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_FORM_ID FK
  }
  ADEMPIERE_R_ISSUEKNOWN }o--o| ADEMPIERE_R_ISSUERECOMMENDATION : "R_ISSUERECOMMENDATION_ID"
  ADEMPIERE_R_ISSUEKNOWN }o--o| ADEMPIERE_R_ISSUESTATUS : "R_ISSUESTATUS_ID"
  ADEMPIERE_R_ISSUEKNOWN }o--o| ADEMPIERE_R_REQUEST : "R_REQUEST_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_R_REQUEST : "R_REQUESTRELATED_ID"
  ADEMPIERE_AD_ISSUE }o--o| ADEMPIERE_R_ISSUEKNOWN : "R_ISSUEKNOWN_ID"
  ADEMPIERE_AD_ISSUE }o--o| ADEMPIERE_R_REQUEST : "R_REQUEST_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.R_ISSUEKNOWN` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__R_ISSUEKNOWN](../../target/silver/tables/adempiere__r_issueknown.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `R_ISSUEKNOWN_ID` | `ADEMPIERE__R_ISSUEKNOWN.R_ISSUEKNOWN_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__R_ISSUEKNOWN.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__R_ISSUEKNOWN.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__R_ISSUEKNOWN.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__R_ISSUEKNOWN.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__R_ISSUEKNOWN.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__R_ISSUEKNOWN.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__R_ISSUEKNOWN.UPDATEDBY` |  |  |
| `ISSUESUMMARY` | `ADEMPIERE__R_ISSUEKNOWN.ISSUESUMMARY` |  |  |
| `RELEASENO` | `ADEMPIERE__R_ISSUEKNOWN.RELEASENO` |  |  |
| `SOURCECLASSNAME` | `ADEMPIERE__R_ISSUEKNOWN.SOURCECLASSNAME` |  |  |
| `SOURCEMETHODNAME` | `ADEMPIERE__R_ISSUEKNOWN.SOURCEMETHODNAME` |  |  |
| `LOGGERNAME` | `ADEMPIERE__R_ISSUEKNOWN.LOGGERNAME` |  |  |
| `LINENO` | `ADEMPIERE__R_ISSUEKNOWN.LINENO` |  |  |
| `DESCRIPTION` | `ADEMPIERE__R_ISSUEKNOWN.DESCRIPTION` |  |  |
| `ISSUESTATUS` | `ADEMPIERE__R_ISSUEKNOWN.ISSUESTATUS` |  |  |
| `R_ISSUESTATUS_ID` | `ADEMPIERE__R_ISSUEKNOWN.R_ISSUESTATUS_ID` |  |  |
| `R_REQUEST_ID` | `ADEMPIERE__R_ISSUEKNOWN.R_REQUEST_ID` |  |  |
| `PROCESSING` | `ADEMPIERE__R_ISSUEKNOWN.PROCESSING` |  |  |
| `R_ISSUERECOMMENDATION_ID` | `ADEMPIERE__R_ISSUEKNOWN.R_ISSUERECOMMENDATION_ID` |  |  |
| `R_ISSUEKNOWN_UU` | `ADEMPIERE__R_ISSUEKNOWN.R_ISSUEKNOWN_UU` |  |  |
