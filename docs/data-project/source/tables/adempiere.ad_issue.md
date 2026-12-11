---
title: "ADEMPIERE.AD_ISSUE"
order: 162
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.ab2f8e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_ISSUE

Compiere Automatic Issue Reporting

<!-- ekos:manual id="source-adempiere.ad_issue" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_ISSUE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `RELEASENO` | `VARCHAR2(10 CHAR)` | NOT NULL | yes |  |  |  |  |  |
| 10 | `VERSION` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `USERNAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 13 | `SUPPORTEMAIL` | `VARCHAR2(60 CHAR)` | null |  |  |  |  | email |  |
| 14 | `DBADDRESS` | `VARCHAR2(255 CHAR)` | null |  |  |  |  | postaladdress |  |
| 15 | `LOCAL_HOST` | `VARCHAR2(120 CHAR)` | null |  |  |  |  |  |  |
| 16 | `OPERATINGSYSTEMINFO` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 17 | `RELEASETAG` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 18 | `DATABASEINFO` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 19 | `JAVAINFO` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 20 | `REMOTE_ADDR` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 21 | `REMOTE_HOST` | `VARCHAR2(120 CHAR)` | null |  |  |  |  |  |  |
| 22 | `ISSUESUMMARY` | `VARCHAR2(2000 CHAR)` | NOT NULL | yes |  |  |  |  |  |
| 23 | `COMMENTS` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 24 | `SOURCECLASSNAME` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  | nationalid |  |
| 25 | `SOURCEMETHODNAME` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 26 | `LOGGERNAME` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 27 | `LINENO` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 28 | `STACKTRACE` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 29 | `ERRORTRACE` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 30 | `RECORD_ID` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 31 | `REQUESTDOCUMENTNO` | `VARCHAR2(30 CHAR)` | null |  |  |  |  |  |  |
| 32 | `A_ASSET_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.A_ASSET.A_ASSET_ID](../../source/tables/adempiere.a_asset.md) |  |  |  |
| 33 | `R_REQUEST_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.R_REQUEST.R_REQUEST_ID](../../source/tables/adempiere.r_request.md) |  |  |  |
| 34 | `RESPONSETEXT` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 35 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 36 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 37 | `ISVANILLASYSTEM` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 38 | `ISREPRODUCIBLE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 39 | `R_ISSUEKNOWN_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.R_ISSUEKNOWN.R_ISSUEKNOWN_ID](../../source/tables/adempiere.r_issueknown.md) |  |  |  |
| 40 | `STATISTICSINFO` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 41 | `PROFILEINFO` | `VARCHAR2(4000 CHAR)` | null | yes |  |  |  |  |  |
| 42 | `SYSTEMSTATUS` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 43 | `R_ISSUEPROJECT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.R_ISSUEPROJECT.R_ISSUEPROJECT_ID](../../source/tables/adempiere.r_issueproject.md) |  |  |  |
| 44 | `R_ISSUEUSER_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.R_ISSUEUSER.R_ISSUEUSER_ID](../../source/tables/adempiere.r_issueuser.md) |  |  |  |
| 45 | `R_ISSUESYSTEM_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.R_ISSUESYSTEM.R_ISSUESYSTEM_ID](../../source/tables/adempiere.r_issuesystem.md) |  |  |  |
| 46 | `ISSUESOURCE` | `CHAR(1)` | null |  |  |  |  |  |  |
| 47 | `AD_WINDOW_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_WINDOW.AD_WINDOW_ID](../../source/tables/adempiere.ad_window.md) |  |  |  |
| 48 | `AD_PROCESS_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_PROCESS.AD_PROCESS_ID](../../source/tables/adempiere.ad_process.md) |  |  |  |
| 49 | `AD_FORM_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_FORM.AD_FORM_ID](../../source/tables/adempiere.ad_form.md) |  |  |  |
| 50 | `AD_ISSUE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.A_ASSET](../../source/tables/adempiere.a_asset.md) | A_ASSET_ID → A_ASSET_ID | AASSET_ADISSUE |
| → references | [ADEMPIERE.AD_FORM](../../source/tables/adempiere.ad_form.md) | AD_FORM_ID → AD_FORM_ID | ADFORM_ADISSUE |
| → references | [ADEMPIERE.AD_PROCESS](../../source/tables/adempiere.ad_process.md) | AD_PROCESS_ID → AD_PROCESS_ID | ADPROCESS_ADISSUE |
| → references | [ADEMPIERE.AD_WINDOW](../../source/tables/adempiere.ad_window.md) | AD_WINDOW_ID → AD_WINDOW_ID | ADWINDOW_ADISSUE |
| → references | [ADEMPIERE.R_ISSUEPROJECT](../../source/tables/adempiere.r_issueproject.md) | R_ISSUEPROJECT_ID → R_ISSUEPROJECT_ID | RISSUEPROJECT_ADISSUE |
| → references | [ADEMPIERE.R_ISSUESYSTEM](../../source/tables/adempiere.r_issuesystem.md) | R_ISSUESYSTEM_ID → R_ISSUESYSTEM_ID | RISSUESYSTEM_AD_ISSUE |
| → references | [ADEMPIERE.R_ISSUEUSER](../../source/tables/adempiere.r_issueuser.md) | R_ISSUEUSER_ID → R_ISSUEUSER_ID | RISSUEUSER_ADISSUE |
| → references | [ADEMPIERE.R_ISSUEKNOWN](../../source/tables/adempiere.r_issueknown.md) | R_ISSUEKNOWN_ID → R_ISSUEKNOWN_ID | RKNOWNISSUE_ADISSUE |
| → references | [ADEMPIERE.R_REQUEST](../../source/tables/adempiere.r_request.md) | R_REQUEST_ID → R_REQUEST_ID | RREQUEST_ADISSUE |

```mermaid
erDiagram
  ADEMPIERE_AD_ISSUE {
    NUMBER AD_ISSUE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 RELEASENO
    VARCHAR2 VERSION
    VARCHAR2 NAME
    VARCHAR2 USERNAME
    VARCHAR2 SUPPORTEMAIL
    VARCHAR2 DBADDRESS
    VARCHAR2 LOCAL_HOST
    VARCHAR2 OPERATINGSYSTEMINFO
    VARCHAR2 RELEASETAG
    VARCHAR2 DATABASEINFO
    VARCHAR2 JAVAINFO
    VARCHAR2 REMOTE_ADDR
    VARCHAR2 REMOTE_HOST
    VARCHAR2 ISSUESUMMARY
    VARCHAR2 COMMENTS
    VARCHAR2 SOURCECLASSNAME
    VARCHAR2 SOURCEMETHODNAME
    VARCHAR2 LOGGERNAME
    NUMBER LINENO
    VARCHAR2 STACKTRACE
    VARCHAR2 ERRORTRACE
    NUMBER RECORD_ID
    VARCHAR2 REQUESTDOCUMENTNO
    NUMBER A_ASSET_ID FK
    NUMBER R_REQUEST_ID FK
    VARCHAR2 RESPONSETEXT
    CHAR PROCESSING
    CHAR PROCESSED
    CHAR ISVANILLASYSTEM
    CHAR ISREPRODUCIBLE
    NUMBER R_ISSUEKNOWN_ID FK
    VARCHAR2 STATISTICSINFO
    VARCHAR2 PROFILEINFO
    CHAR SYSTEMSTATUS
    NUMBER R_ISSUEPROJECT_ID FK
    NUMBER R_ISSUEUSER_ID FK
    NUMBER R_ISSUESYSTEM_ID FK
    CHAR ISSUESOURCE
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_FORM_ID FK
    VARCHAR2 AD_ISSUE_UU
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
  ADEMPIERE_AD_FORM {
    NUMBER AD_FORM_ID PK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_CTXHELP_ID FK
  }
  ADEMPIERE_AD_PROCESS {
    NUMBER AD_PROCESS_ID PK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_REPORTVIEW_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER AD_FORM_ID FK
    NUMBER AD_CTXHELP_ID FK
  }
  ADEMPIERE_AD_WINDOW {
    NUMBER AD_WINDOW_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_IMAGE_ID FK
    NUMBER AD_COLOR_ID FK
  }
  ADEMPIERE_R_ISSUEPROJECT {
    NUMBER R_ISSUEPROJECT_ID PK
    NUMBER A_ASSET_ID FK
    NUMBER C_PROJECT_ID FK
  }
  ADEMPIERE_R_ISSUESYSTEM {
    NUMBER R_ISSUESYSTEM_ID PK
    NUMBER A_ASSET_ID FK
  }
  ADEMPIERE_R_ISSUEUSER {
    NUMBER R_ISSUEUSER_ID PK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_R_ISSUEKNOWN {
    NUMBER R_ISSUEKNOWN_ID PK
    NUMBER R_ISSUESTATUS_ID FK
    NUMBER R_REQUEST_ID FK
    NUMBER R_ISSUERECOMMENDATION_ID FK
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
  ADEMPIERE_AD_ISSUE }o--o| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_AD_ISSUE }o--o| ADEMPIERE_AD_FORM : "AD_FORM_ID"
  ADEMPIERE_AD_ISSUE }o--o| ADEMPIERE_AD_PROCESS : "AD_PROCESS_ID"
  ADEMPIERE_AD_ISSUE }o--o| ADEMPIERE_AD_WINDOW : "AD_WINDOW_ID"
  ADEMPIERE_AD_ISSUE }o--o| ADEMPIERE_R_ISSUEPROJECT : "R_ISSUEPROJECT_ID"
  ADEMPIERE_AD_ISSUE }o--o| ADEMPIERE_R_ISSUESYSTEM : "R_ISSUESYSTEM_ID"
  ADEMPIERE_AD_ISSUE }o--o| ADEMPIERE_R_ISSUEUSER : "R_ISSUEUSER_ID"
  ADEMPIERE_AD_ISSUE }o--o| ADEMPIERE_R_ISSUEKNOWN : "R_ISSUEKNOWN_ID"
  ADEMPIERE_AD_ISSUE }o--o| ADEMPIERE_R_REQUEST : "R_REQUEST_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_A_ASSET : "A_PARENT_ASSET_ID"
  ADEMPIERE_AD_PROCESS }o--o| ADEMPIERE_AD_FORM : "AD_FORM_ID"
  ADEMPIERE_R_ISSUEPROJECT }o--o| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_R_ISSUESYSTEM }o--o| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_R_ISSUEKNOWN }o--o| ADEMPIERE_R_REQUEST : "R_REQUEST_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_R_REQUEST : "R_REQUESTRELATED_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_ISSUE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_ISSUE](../../target/silver/tables/adempiere__ad_issue.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_ISSUE_ID` | `ADEMPIERE__AD_ISSUE.AD_ISSUE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_ISSUE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_ISSUE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_ISSUE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_ISSUE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_ISSUE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_ISSUE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_ISSUE.UPDATEDBY` |  |  |
| `RELEASENO` | `ADEMPIERE__AD_ISSUE.RELEASENO` |  |  |
| `VERSION` | `ADEMPIERE__AD_ISSUE.VERSION` |  |  |
| `NAME` | `ADEMPIERE__AD_ISSUE.NAME` |  |  |
| `USERNAME` | `ADEMPIERE__AD_ISSUE.USERNAME` |  |  |
| `SUPPORTEMAIL` | `ADEMPIERE__AD_ISSUE.SUPPORTEMAIL` |  |  |
| `DBADDRESS` | `ADEMPIERE__AD_ISSUE.DBADDRESS` |  |  |
| `LOCAL_HOST` | `ADEMPIERE__AD_ISSUE.LOCAL_HOST` |  |  |
| `OPERATINGSYSTEMINFO` | `ADEMPIERE__AD_ISSUE.OPERATINGSYSTEMINFO` |  |  |
| `RELEASETAG` | `ADEMPIERE__AD_ISSUE.RELEASETAG` |  |  |
| `DATABASEINFO` | `ADEMPIERE__AD_ISSUE.DATABASEINFO` |  |  |
| `JAVAINFO` | `ADEMPIERE__AD_ISSUE.JAVAINFO` |  |  |
| `REMOTE_ADDR` | `ADEMPIERE__AD_ISSUE.REMOTE_ADDR` |  |  |
| `REMOTE_HOST` | `ADEMPIERE__AD_ISSUE.REMOTE_HOST` |  |  |
| `ISSUESUMMARY` | `ADEMPIERE__AD_ISSUE.ISSUESUMMARY` |  |  |
| `COMMENTS` | `ADEMPIERE__AD_ISSUE.COMMENTS` |  |  |
| `SOURCECLASSNAME` | `ADEMPIERE__AD_ISSUE.SOURCECLASSNAME` |  |  |
| `SOURCEMETHODNAME` | `ADEMPIERE__AD_ISSUE.SOURCEMETHODNAME` |  |  |
| `LOGGERNAME` | `ADEMPIERE__AD_ISSUE.LOGGERNAME` |  |  |
| `LINENO` | `ADEMPIERE__AD_ISSUE.LINENO` |  |  |
| `STACKTRACE` | `ADEMPIERE__AD_ISSUE.STACKTRACE` |  |  |
| `ERRORTRACE` | `ADEMPIERE__AD_ISSUE.ERRORTRACE` |  |  |
| `RECORD_ID` | `ADEMPIERE__AD_ISSUE.RECORD_ID` |  |  |
| `REQUESTDOCUMENTNO` | `ADEMPIERE__AD_ISSUE.REQUESTDOCUMENTNO` |  |  |
| `A_ASSET_ID` | `ADEMPIERE__AD_ISSUE.A_ASSET_ID` |  |  |
| `R_REQUEST_ID` | `ADEMPIERE__AD_ISSUE.R_REQUEST_ID` |  |  |
| `RESPONSETEXT` | `ADEMPIERE__AD_ISSUE.RESPONSETEXT` |  |  |
| `PROCESSING` | `ADEMPIERE__AD_ISSUE.PROCESSING` |  |  |
| `PROCESSED` | `ADEMPIERE__AD_ISSUE.PROCESSED` |  |  |
| `ISVANILLASYSTEM` | `ADEMPIERE__AD_ISSUE.ISVANILLASYSTEM` |  |  |
| `ISREPRODUCIBLE` | `ADEMPIERE__AD_ISSUE.ISREPRODUCIBLE` |  |  |
| `R_ISSUEKNOWN_ID` | `ADEMPIERE__AD_ISSUE.R_ISSUEKNOWN_ID` |  |  |
| `STATISTICSINFO` | `ADEMPIERE__AD_ISSUE.STATISTICSINFO` |  |  |
| `PROFILEINFO` | `ADEMPIERE__AD_ISSUE.PROFILEINFO` |  |  |
| `SYSTEMSTATUS` | `ADEMPIERE__AD_ISSUE.SYSTEMSTATUS` |  |  |
| `R_ISSUEPROJECT_ID` | `ADEMPIERE__AD_ISSUE.R_ISSUEPROJECT_ID` |  |  |
| `R_ISSUEUSER_ID` | `ADEMPIERE__AD_ISSUE.R_ISSUEUSER_ID` |  |  |
| `R_ISSUESYSTEM_ID` | `ADEMPIERE__AD_ISSUE.R_ISSUESYSTEM_ID` |  |  |
| `ISSUESOURCE` | `ADEMPIERE__AD_ISSUE.ISSUESOURCE` |  |  |
| `AD_WINDOW_ID` | `ADEMPIERE__AD_ISSUE.AD_WINDOW_ID` |  |  |
| `AD_PROCESS_ID` | `ADEMPIERE__AD_ISSUE.AD_PROCESS_ID` |  |  |
| `AD_FORM_ID` | `ADEMPIERE__AD_ISSUE.AD_FORM_ID` |  |  |
| `AD_ISSUE_UU` | `ADEMPIERE__AD_ISSUE.AD_ISSUE_UU` |  |  |
