---
title: "ADEMPIERE.M_CHANGEREQUEST"
order: 719
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.1c0272
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_CHANGEREQUEST

Change Request

<!-- ekos:manual id="source-adempiere.m_changerequest" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_CHANGEREQUEST_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `M_CHANGENOTICE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_CHANGENOTICE.M_CHANGENOTICE_ID](../../source/tables/adempiere.m_changenotice.md) |  |  |  |
| 10 | `DOCUMENTNO` | `VARCHAR2(30 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 13 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 14 | `DETAILINFO` | `CLOB` | null |  |  |  |  |  |  |
| 15 | `M_FIXCHANGENOTICE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_CHANGENOTICE.M_CHANGENOTICE_ID](../../source/tables/adempiere.m_changenotice.md) |  |  |  |
| 16 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 17 | `ISAPPROVED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 18 | `PP_PRODUCT_BOM_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.PP_PRODUCT_BOM.PP_PRODUCT_BOM_ID](../../source/tables/adempiere.pp_product_bom.md) |  |  |  |
| 19 | `M_CHANGEREQUEST_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_CHANGENOTICE](../../source/tables/adempiere.m_changenotice.md) | M_CHANGENOTICE_ID → M_CHANGENOTICE_ID | MCN_MCR |
| → references | [ADEMPIERE.M_CHANGENOTICE](../../source/tables/adempiere.m_changenotice.md) | M_FIXCHANGENOTICE_ID → M_CHANGENOTICE_ID | MFIXCHANGENOTICE_MCHANGEREQUES |
| → references | [ADEMPIERE.PP_PRODUCT_BOM](../../source/tables/adempiere.pp_product_bom.md) | PP_PRODUCT_BOM_ID → PP_PRODUCT_BOM_ID | PPPRODUCTBOM_MCHANGEREQUEST |
| ← referenced by | [ADEMPIERE.R_REQUEST](../../source/tables/adempiere.r_request.md) | M_CHANGEREQUEST_ID → M_CHANGEREQUEST_ID | MCHANGEREQUEST_RREQUEST |

```mermaid
erDiagram
  ADEMPIERE_M_CHANGEREQUEST {
    NUMBER M_CHANGEREQUEST_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER M_CHANGENOTICE_ID FK
    VARCHAR2 DOCUMENTNO
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    CLOB DETAILINFO
    NUMBER M_FIXCHANGENOTICE_ID FK
    CHAR PROCESSED
    CHAR ISAPPROVED
    NUMBER PP_PRODUCT_BOM_ID FK
    VARCHAR2 M_CHANGEREQUEST_UU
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
  ADEMPIERE_M_CHANGEREQUEST }o--o| ADEMPIERE_M_CHANGENOTICE : "M_CHANGENOTICE_ID"
  ADEMPIERE_M_CHANGEREQUEST }o--o| ADEMPIERE_M_CHANGENOTICE : "M_FIXCHANGENOTICE_ID"
  ADEMPIERE_M_CHANGEREQUEST }o--o| ADEMPIERE_PP_PRODUCT_BOM : "PP_PRODUCT_BOM_ID"
  ADEMPIERE_PP_PRODUCT_BOM }o--o| ADEMPIERE_M_CHANGENOTICE : "M_CHANGENOTICE_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_M_CHANGEREQUEST : "M_CHANGEREQUEST_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_M_CHANGENOTICE : "M_FIXCHANGENOTICE_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_R_REQUEST : "R_REQUESTRELATED_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_CHANGEREQUEST` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_CHANGEREQUEST](../../target/silver/tables/adempiere__m_changerequest.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_CHANGEREQUEST_ID` | `ADEMPIERE__M_CHANGEREQUEST.M_CHANGEREQUEST_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_CHANGEREQUEST.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_CHANGEREQUEST.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_CHANGEREQUEST.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_CHANGEREQUEST.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_CHANGEREQUEST.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_CHANGEREQUEST.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_CHANGEREQUEST.UPDATEDBY` |  |  |
| `M_CHANGENOTICE_ID` | `ADEMPIERE__M_CHANGEREQUEST.M_CHANGENOTICE_ID` |  |  |
| `DOCUMENTNO` | `ADEMPIERE__M_CHANGEREQUEST.DOCUMENTNO` |  |  |
| `NAME` | `ADEMPIERE__M_CHANGEREQUEST.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_CHANGEREQUEST.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__M_CHANGEREQUEST.HELP` |  |  |
| `DETAILINFO` | `ADEMPIERE__M_CHANGEREQUEST.DETAILINFO` |  |  |
| `M_FIXCHANGENOTICE_ID` | `ADEMPIERE__M_CHANGEREQUEST.M_FIXCHANGENOTICE_ID` |  |  |
| `PROCESSED` | `ADEMPIERE__M_CHANGEREQUEST.PROCESSED` |  |  |
| `ISAPPROVED` | `ADEMPIERE__M_CHANGEREQUEST.ISAPPROVED` |  |  |
| `PP_PRODUCT_BOM_ID` | `ADEMPIERE__M_CHANGEREQUEST.PP_PRODUCT_BOM_ID` |  |  |
| `M_CHANGEREQUEST_UU` | `ADEMPIERE__M_CHANGEREQUEST.M_CHANGEREQUEST_UU` |  |  |
