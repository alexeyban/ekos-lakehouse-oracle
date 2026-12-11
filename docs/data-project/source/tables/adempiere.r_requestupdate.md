---
title: "ADEMPIERE.R_REQUESTUPDATE"
order: 904
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.c12a3e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.R_REQUESTUPDATE

<!-- ekos:manual id="source-adempiere.r_requestupdate" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `R_REQUESTUPDATE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `R_REQUEST_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.R_REQUEST.R_REQUEST_ID](../../source/tables/adempiere.r_request.md) |  |  |  |
| 10 | `CONFIDENTIALTYPEENTRY` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 11 | `STARTTIME` | `DATE` | null |  |  |  |  |  |  |
| 12 | `ENDTIME` | `DATE` | null |  |  |  |  |  |  |
| 13 | `QTYSPENT` | `NUMBER` | null | yes |  |  |  |  |  |
| 14 | `QTYINVOICED` | `NUMBER` | null | yes |  |  |  |  |  |
| 15 | `M_PRODUCTSPENT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 16 | `RESULT` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 17 | `R_REQUESTUPDATE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCTSPENT_ID → M_PRODUCT_ID | MPRODUCTSPENT_RREQUESTUPDATE |
| → references | [ADEMPIERE.R_REQUEST](../../source/tables/adempiere.r_request.md) | R_REQUEST_ID → R_REQUEST_ID | RREQUEST_RREQUESTUPDATE |

```mermaid
erDiagram
  ADEMPIERE_R_REQUESTUPDATE {
    NUMBER R_REQUESTUPDATE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER R_REQUEST_ID FK
    CHAR CONFIDENTIALTYPEENTRY
    DATE STARTTIME
    DATE ENDTIME
    NUMBER QTYSPENT
    NUMBER QTYINVOICED
    NUMBER M_PRODUCTSPENT_ID FK
    VARCHAR2 RESULT
    VARCHAR2 R_REQUESTUPDATE_UU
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
  ADEMPIERE_R_REQUESTUPDATE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCTSPENT_ID"
  ADEMPIERE_R_REQUESTUPDATE }o--|| ADEMPIERE_R_REQUEST : "R_REQUEST_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCTSPENT_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_R_REQUEST : "R_REQUESTRELATED_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.R_REQUESTUPDATE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__R_REQUESTUPDATE](../../target/silver/tables/adempiere__r_requestupdate.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `R_REQUESTUPDATE_ID` | `ADEMPIERE__R_REQUESTUPDATE.R_REQUESTUPDATE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__R_REQUESTUPDATE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__R_REQUESTUPDATE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__R_REQUESTUPDATE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__R_REQUESTUPDATE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__R_REQUESTUPDATE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__R_REQUESTUPDATE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__R_REQUESTUPDATE.UPDATEDBY` |  |  |
| `R_REQUEST_ID` | `ADEMPIERE__R_REQUESTUPDATE.R_REQUEST_ID` |  |  |
| `CONFIDENTIALTYPEENTRY` | `ADEMPIERE__R_REQUESTUPDATE.CONFIDENTIALTYPEENTRY` |  |  |
| `STARTTIME` | `ADEMPIERE__R_REQUESTUPDATE.STARTTIME` |  |  |
| `ENDTIME` | `ADEMPIERE__R_REQUESTUPDATE.ENDTIME` |  |  |
| `QTYSPENT` | `ADEMPIERE__R_REQUESTUPDATE.QTYSPENT` |  |  |
| `QTYINVOICED` | `ADEMPIERE__R_REQUESTUPDATE.QTYINVOICED` |  |  |
| `M_PRODUCTSPENT_ID` | `ADEMPIERE__R_REQUESTUPDATE.M_PRODUCTSPENT_ID` |  |  |
| `RESULT` | `ADEMPIERE__R_REQUESTUPDATE.RESULT` |  |  |
| `R_REQUESTUPDATE_UU` | `ADEMPIERE__R_REQUESTUPDATE.R_REQUESTUPDATE_UU` |  |  |
