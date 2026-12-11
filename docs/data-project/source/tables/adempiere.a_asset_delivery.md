---
title: "ADEMPIERE.A_ASSET_DELIVERY"
order: 362
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.720315
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.A_ASSET_DELIVERY

<!-- ekos:manual id="source-adempiere.a_asset_delivery" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `A_ASSET_DELIVERY_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `A_ASSET_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.A_ASSET.A_ASSET_ID](../../source/tables/adempiere.a_asset.md) |  |  |  |
| 10 | `MOVEMENTDATE` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 11 | `SERNO` | `VARCHAR2(40 CHAR)` | null |  |  |  |  |  |  |
| 12 | `LOT` | `VARCHAR2(40 CHAR)` | null |  |  |  |  |  |  |
| 13 | `VERSIONNO` | `VARCHAR2(20 CHAR)` | null |  |  |  |  |  |  |
| 14 | `M_INOUTLINE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_INOUTLINE.M_INOUTLINE_ID](../../source/tables/adempiere.m_inoutline.md) |  |  |  |
| 15 | `EMAIL` | `VARCHAR2(60 CHAR)` | null |  |  |  |  | email |  |
| 16 | `MESSAGEID` | `VARCHAR2(120 CHAR)` | null |  |  |  |  |  |  |
| 17 | `DELIVERYCONFIRMATION` | `VARCHAR2(120 CHAR)` | null |  |  |  |  |  |  |
| 18 | `URL` | `VARCHAR2(120 CHAR)` | null |  |  |  |  |  |  |
| 19 | `REMOTE_ADDR` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 20 | `REMOTE_HOST` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 21 | `REFERRER` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 22 | `AD_USER_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 23 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 24 | `M_PRODUCTDOWNLOAD_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_PRODUCTDOWNLOAD.M_PRODUCTDOWNLOAD_ID](../../source/tables/adempiere.m_productdownload.md) |  |  |  |
| 25 | `A_ASSET_DELIVERY_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.A_ASSET](../../source/tables/adempiere.a_asset.md) | A_ASSET_ID → A_ASSET_ID | AASSET_AASSETDELIVERY |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_AASSETDELIVERY |
| → references | [ADEMPIERE.M_INOUTLINE](../../source/tables/adempiere.m_inoutline.md) | M_INOUTLINE_ID → M_INOUTLINE_ID | MOUTLINE_AASSETDELIVERY |
| → references | [ADEMPIERE.M_PRODUCTDOWNLOAD](../../source/tables/adempiere.m_productdownload.md) | M_PRODUCTDOWNLOAD_ID → M_PRODUCTDOWNLOAD_ID | MPRODUCTDL_AASSETDELIVERY |

```mermaid
erDiagram
  ADEMPIERE_A_ASSET_DELIVERY {
    NUMBER A_ASSET_DELIVERY_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER A_ASSET_ID FK
    DATE MOVEMENTDATE
    VARCHAR2 SERNO
    VARCHAR2 LOT
    VARCHAR2 VERSIONNO
    NUMBER M_INOUTLINE_ID FK
    VARCHAR2 EMAIL
    VARCHAR2 MESSAGEID
    VARCHAR2 DELIVERYCONFIRMATION
    VARCHAR2 URL
    VARCHAR2 REMOTE_ADDR
    VARCHAR2 REMOTE_HOST
    VARCHAR2 REFERRER
    NUMBER AD_USER_ID FK
    VARCHAR2 DESCRIPTION
    NUMBER M_PRODUCTDOWNLOAD_ID FK
    VARCHAR2 A_ASSET_DELIVERY_UU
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
  ADEMPIERE_M_INOUTLINE {
    NUMBER M_INOUTLINE_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER M_INOUT_ID FK
    NUMBER C_ORDERLINE_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_UOM_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER REF_INOUTLINE_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER M_RMALINE_ID FK
    NUMBER REVERSALLINE_ID FK
  }
  ADEMPIERE_M_PRODUCTDOWNLOAD {
    NUMBER M_PRODUCTDOWNLOAD_ID PK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_A_ASSET_DELIVERY }o--|| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_A_ASSET_DELIVERY }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_A_ASSET_DELIVERY }o--o| ADEMPIERE_M_INOUTLINE : "M_INOUTLINE_ID"
  ADEMPIERE_A_ASSET_DELIVERY }o--o| ADEMPIERE_M_PRODUCTDOWNLOAD : "M_PRODUCTDOWNLOAD_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_A_ASSET : "A_PARENT_ASSET_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_M_INOUTLINE : "M_INOUTLINE_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_M_INOUTLINE }o--o| ADEMPIERE_M_INOUTLINE : "REF_INOUTLINE_ID"
  ADEMPIERE_M_INOUTLINE }o--o| ADEMPIERE_M_INOUTLINE : "REVERSALLINE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.A_ASSET_DELIVERY` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__A_ASSET_DELIVERY](../../target/silver/tables/adempiere__a_asset_delivery.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `A_ASSET_DELIVERY_ID` | `ADEMPIERE__A_ASSET_DELIVERY.A_ASSET_DELIVERY_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__A_ASSET_DELIVERY.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__A_ASSET_DELIVERY.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__A_ASSET_DELIVERY.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__A_ASSET_DELIVERY.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__A_ASSET_DELIVERY.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__A_ASSET_DELIVERY.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__A_ASSET_DELIVERY.UPDATEDBY` |  |  |
| `A_ASSET_ID` | `ADEMPIERE__A_ASSET_DELIVERY.A_ASSET_ID` |  |  |
| `MOVEMENTDATE` | `ADEMPIERE__A_ASSET_DELIVERY.MOVEMENTDATE` |  |  |
| `SERNO` | `ADEMPIERE__A_ASSET_DELIVERY.SERNO` |  |  |
| `LOT` | `ADEMPIERE__A_ASSET_DELIVERY.LOT` |  |  |
| `VERSIONNO` | `ADEMPIERE__A_ASSET_DELIVERY.VERSIONNO` |  |  |
| `M_INOUTLINE_ID` | `ADEMPIERE__A_ASSET_DELIVERY.M_INOUTLINE_ID` |  |  |
| `EMAIL` | `ADEMPIERE__A_ASSET_DELIVERY.EMAIL` |  |  |
| `MESSAGEID` | `ADEMPIERE__A_ASSET_DELIVERY.MESSAGEID` |  |  |
| `DELIVERYCONFIRMATION` | `ADEMPIERE__A_ASSET_DELIVERY.DELIVERYCONFIRMATION` |  |  |
| `URL` | `ADEMPIERE__A_ASSET_DELIVERY.URL` |  |  |
| `REMOTE_ADDR` | `ADEMPIERE__A_ASSET_DELIVERY.REMOTE_ADDR` |  |  |
| `REMOTE_HOST` | `ADEMPIERE__A_ASSET_DELIVERY.REMOTE_HOST` |  |  |
| `REFERRER` | `ADEMPIERE__A_ASSET_DELIVERY.REFERRER` |  |  |
| `AD_USER_ID` | `ADEMPIERE__A_ASSET_DELIVERY.AD_USER_ID` |  |  |
| `DESCRIPTION` | `ADEMPIERE__A_ASSET_DELIVERY.DESCRIPTION` |  |  |
| `M_PRODUCTDOWNLOAD_ID` | `ADEMPIERE__A_ASSET_DELIVERY.M_PRODUCTDOWNLOAD_ID` |  |  |
| `A_ASSET_DELIVERY_UU` | `ADEMPIERE__A_ASSET_DELIVERY.A_ASSET_DELIVERY_UU` |  |  |
