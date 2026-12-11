---
title: "ADEMPIERE.R_STATUS"
order: 908
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.4d700a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.R_STATUS

<!-- ekos:manual id="source-adempiere.r_status" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `R_STATUS_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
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
| 12 | `ISDEFAULT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `ISOPEN` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `ISCLOSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 16 | `NEXT_STATUS_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.R_STATUS.R_STATUS_ID](../../source/tables/adempiere.r_status.md) |  |  |  |
| 17 | `UPDATE_STATUS_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.R_STATUS.R_STATUS_ID](../../source/tables/adempiere.r_status.md) |  |  |  |
| 18 | `TIMEOUTDAYS` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 19 | `ISWEBCANUPDATE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 20 | `ISFINALCLOSE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 21 | `SEQNO` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 22 | `R_STATUSCATEGORY_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.R_STATUSCATEGORY.R_STATUSCATEGORY_ID](../../source/tables/adempiere.r_statuscategory.md) |  |  |  |
| 23 | `R_STATUS_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.R_STATUS](../../source/tables/adempiere.r_status.md) | NEXT_STATUS_ID → R_STATUS_ID | NEXTSTATUS_RSTATUS |
| → references | [ADEMPIERE.R_STATUSCATEGORY](../../source/tables/adempiere.r_statuscategory.md) | R_STATUSCATEGORY_ID → R_STATUSCATEGORY_ID | RSTATUSCATEGORY_RSTATUS |
| → references | [ADEMPIERE.R_STATUS](../../source/tables/adempiere.r_status.md) | UPDATE_STATUS_ID → R_STATUS_ID | UPDATESTATUS_RSTATUS |
| ← referenced by | [ADEMPIERE.R_REQUEST](../../source/tables/adempiere.r_request.md) | R_STATUS_ID → R_STATUS_ID | RSTATUS_RREQUEST |
| ← referenced by | [ADEMPIERE.R_REQUESTACTION](../../source/tables/adempiere.r_requestaction.md) | R_STATUS_ID → R_STATUS_ID | RSTATUS_RREQUESTACTION |
| ← referenced by | [ADEMPIERE.R_STATUS](../../source/tables/adempiere.r_status.md) | NEXT_STATUS_ID → R_STATUS_ID | NEXTSTATUS_RSTATUS |
| ← referenced by | [ADEMPIERE.R_STATUS](../../source/tables/adempiere.r_status.md) | UPDATE_STATUS_ID → R_STATUS_ID | UPDATESTATUS_RSTATUS |

```mermaid
erDiagram
  ADEMPIERE_R_STATUS {
    NUMBER R_STATUS_ID PK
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
    CHAR ISDEFAULT
    CHAR ISOPEN
    CHAR ISCLOSED
    VARCHAR2 VALUE
    NUMBER NEXT_STATUS_ID FK
    NUMBER UPDATE_STATUS_ID FK
    NUMBER TIMEOUTDAYS
    CHAR ISWEBCANUPDATE
    CHAR ISFINALCLOSE
    NUMBER SEQNO
    NUMBER R_STATUSCATEGORY_ID FK
    VARCHAR2 R_STATUS_UU
  }
  ADEMPIERE_R_STATUSCATEGORY {
    NUMBER R_STATUSCATEGORY_ID PK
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
  ADEMPIERE_R_STATUS }o--o| ADEMPIERE_R_STATUS : "NEXT_STATUS_ID"
  ADEMPIERE_R_STATUS }o--|| ADEMPIERE_R_STATUSCATEGORY : "R_STATUSCATEGORY_ID"
  ADEMPIERE_R_STATUS }o--o| ADEMPIERE_R_STATUS : "UPDATE_STATUS_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_R_REQUEST : "R_REQUESTRELATED_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_R_STATUS : "R_STATUS_ID"
  ADEMPIERE_R_REQUESTACTION }o--|| ADEMPIERE_R_REQUEST : "R_REQUEST_ID"
  ADEMPIERE_R_REQUESTACTION }o--o| ADEMPIERE_R_STATUS : "R_STATUS_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.R_STATUS` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 4 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__R_STATUS](../../target/silver/tables/adempiere__r_status.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `R_STATUS_ID` | `ADEMPIERE__R_STATUS.R_STATUS_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__R_STATUS.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__R_STATUS.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__R_STATUS.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__R_STATUS.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__R_STATUS.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__R_STATUS.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__R_STATUS.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__R_STATUS.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__R_STATUS.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__R_STATUS.HELP` |  |  |
| `ISDEFAULT` | `ADEMPIERE__R_STATUS.ISDEFAULT` |  |  |
| `ISOPEN` | `ADEMPIERE__R_STATUS.ISOPEN` |  |  |
| `ISCLOSED` | `ADEMPIERE__R_STATUS.ISCLOSED` |  |  |
| `VALUE` | `ADEMPIERE__R_STATUS.VALUE` |  |  |
| `NEXT_STATUS_ID` | `ADEMPIERE__R_STATUS.NEXT_STATUS_ID` |  |  |
| `UPDATE_STATUS_ID` | `ADEMPIERE__R_STATUS.UPDATE_STATUS_ID` |  |  |
| `TIMEOUTDAYS` | `ADEMPIERE__R_STATUS.TIMEOUTDAYS` |  |  |
| `ISWEBCANUPDATE` | `ADEMPIERE__R_STATUS.ISWEBCANUPDATE` |  |  |
| `ISFINALCLOSE` | `ADEMPIERE__R_STATUS.ISFINALCLOSE` |  |  |
| `SEQNO` | `ADEMPIERE__R_STATUS.SEQNO` |  |  |
| `R_STATUSCATEGORY_ID` | `ADEMPIERE__R_STATUS.R_STATUSCATEGORY_ID` |  |  |
| `R_STATUS_UU` | `ADEMPIERE__R_STATUS.R_STATUS_UU` |  |  |
