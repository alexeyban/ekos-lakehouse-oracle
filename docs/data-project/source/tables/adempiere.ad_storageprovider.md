---
title: "ADEMPIERE.AD_STORAGEPROVIDER"
order: 258
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a81f40
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_STORAGEPROVIDER

<!-- ekos:manual id="source-adempiere.ad_storageprovider" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 3 | `AD_STORAGEPROVIDER_ID` | `NUMBER(10,0)` | NOT NULL | yes | PK |  |  |  |  |
| 4 | `AD_STORAGEPROVIDER_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 7 | `FOLDER` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `METHOD` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `PASSWORD` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  | credential |  |
| 12 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 13 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `URL` | `VARCHAR2(225 CHAR)` | null | yes |  |  |  |  |  |
| 15 | `USERNAME` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 16 | `ISDEFAULT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.AD_ARCHIVE](../../source/tables/adempiere.ad_archive.md) | AD_STORAGEPROVIDER_ID → AD_STORAGEPROVIDER_ID | ADSTORAGEPROVIDER_ADARCHIVE |
| ← referenced by | [ADEMPIERE.AD_ATTACHMENT](../../source/tables/adempiere.ad_attachment.md) | AD_STORAGEPROVIDER_ID → AD_STORAGEPROVIDER_ID | ADSTORAGEPROVIDER_ADATTACHMENT |
| ← referenced by | [ADEMPIERE.AD_CLIENTINFO](../../source/tables/adempiere.ad_clientinfo.md) | AD_STORAGEPROVIDER_ID → AD_STORAGEPROVIDER_ID | ADSTORAGEPROVIDER_ADCLIENTINFO |
| ← referenced by | [ADEMPIERE.AD_CLIENTINFO](../../source/tables/adempiere.ad_clientinfo.md) | STORAGEARCHIVE_ID → AD_STORAGEPROVIDER_ID | STORAGEARCHIVE_ADCLIENTINFO |
| ← referenced by | [ADEMPIERE.AD_CLIENTINFO](../../source/tables/adempiere.ad_clientinfo.md) | STORAGEIMAGE_ID → AD_STORAGEPROVIDER_ID | STORAGEIMAGE_ADCLIENTINFO |
| ← referenced by | [ADEMPIERE.AD_IMAGE](../../source/tables/adempiere.ad_image.md) | AD_STORAGEPROVIDER_ID → AD_STORAGEPROVIDER_ID | ADSTORAGEPROVIDER_ADIMAGE |

```mermaid
erDiagram
  ADEMPIERE_AD_STORAGEPROVIDER {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_STORAGEPROVIDER_ID PK
    VARCHAR2 AD_STORAGEPROVIDER_UU
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 FOLDER
    CHAR ISACTIVE
    VARCHAR2 METHOD
    VARCHAR2 NAME
    VARCHAR2 PASSWORD
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 URL
    VARCHAR2 USERNAME
    CHAR ISDEFAULT
  }
  ADEMPIERE_AD_ARCHIVE {
    NUMBER AD_ARCHIVE_ID PK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_STORAGEPROVIDER_ID FK
  }
  ADEMPIERE_AD_ATTACHMENT {
    NUMBER AD_ATTACHMENT_ID PK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_STORAGEPROVIDER_ID FK
  }
  ADEMPIERE_AD_CLIENTINFO {
    NUMBER AD_CLIENT_ID PK,FK
    NUMBER C_CALENDAR_ID FK
    NUMBER C_ACCTSCHEMA1_ID FK
    NUMBER C_UOM_VOLUME_ID FK
    NUMBER C_UOM_WEIGHT_ID FK
    NUMBER C_UOM_LENGTH_ID FK
    NUMBER C_UOM_TIME_ID FK
    NUMBER AD_TREE_MENU_ID FK
    NUMBER AD_TREE_ORG_ID FK
    NUMBER AD_TREE_BPARTNER_ID FK
    NUMBER AD_TREE_PROJECT_ID FK
    NUMBER AD_TREE_SALESREGION_ID FK
    NUMBER AD_TREE_PRODUCT_ID FK
    NUMBER M_PRODUCTFREIGHT_ID FK
    NUMBER C_BPARTNERCASHTRX_ID FK
    NUMBER AD_TREE_ACTIVITY_ID FK
    NUMBER AD_TREE_CAMPAIGN_ID FK
    NUMBER LOGO_ID FK
    NUMBER LOGOREPORT_ID FK
    NUMBER LOGOWEB_ID FK
    NUMBER AD_STORAGEPROVIDER_ID FK
    NUMBER STORAGEARCHIVE_ID FK
    NUMBER C_CHARGEFREIGHT_ID FK
    NUMBER STORAGEIMAGE_ID FK
  }
  ADEMPIERE_AD_IMAGE {
    NUMBER AD_IMAGE_ID PK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_STORAGEPROVIDER_ID FK
  }
  ADEMPIERE_AD_ARCHIVE }o--o| ADEMPIERE_AD_STORAGEPROVIDER : "AD_STORAGEPROVIDER_ID"
  ADEMPIERE_AD_ATTACHMENT }o--o| ADEMPIERE_AD_STORAGEPROVIDER : "AD_STORAGEPROVIDER_ID"
  ADEMPIERE_AD_CLIENTINFO }o--o| ADEMPIERE_AD_STORAGEPROVIDER : "AD_STORAGEPROVIDER_ID"
  ADEMPIERE_AD_CLIENTINFO }o--o| ADEMPIERE_AD_IMAGE : "LOGOREPORT_ID"
  ADEMPIERE_AD_CLIENTINFO }o--o| ADEMPIERE_AD_IMAGE : "LOGOWEB_ID"
  ADEMPIERE_AD_CLIENTINFO }o--o| ADEMPIERE_AD_IMAGE : "LOGO_ID"
  ADEMPIERE_AD_CLIENTINFO }o--o| ADEMPIERE_AD_STORAGEPROVIDER : "STORAGEARCHIVE_ID"
  ADEMPIERE_AD_CLIENTINFO }o--o| ADEMPIERE_AD_STORAGEPROVIDER : "STORAGEIMAGE_ID"
  ADEMPIERE_AD_IMAGE }o--o| ADEMPIERE_AD_STORAGEPROVIDER : "AD_STORAGEPROVIDER_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_STORAGEPROVIDER` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_STORAGEPROVIDER](../../target/silver/tables/adempiere__ad_storageprovider.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_STORAGEPROVIDER.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_STORAGEPROVIDER.AD_ORG_ID` |  |  |
| `AD_STORAGEPROVIDER_ID` | `ADEMPIERE__AD_STORAGEPROVIDER.AD_STORAGEPROVIDER_ID` |  |  |
| `AD_STORAGEPROVIDER_UU` | `ADEMPIERE__AD_STORAGEPROVIDER.AD_STORAGEPROVIDER_UU` |  |  |
| `CREATED` | `ADEMPIERE__AD_STORAGEPROVIDER.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_STORAGEPROVIDER.CREATEDBY` |  |  |
| `FOLDER` | `ADEMPIERE__AD_STORAGEPROVIDER.FOLDER` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_STORAGEPROVIDER.ISACTIVE` |  |  |
| `METHOD` | `ADEMPIERE__AD_STORAGEPROVIDER.METHOD` |  |  |
| `NAME` | `ADEMPIERE__AD_STORAGEPROVIDER.NAME` |  |  |
| `PASSWORD` | `ADEMPIERE__AD_STORAGEPROVIDER.PASSWORD` |  |  |
| `UPDATED` | `ADEMPIERE__AD_STORAGEPROVIDER.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_STORAGEPROVIDER.UPDATEDBY` |  |  |
| `URL` | `ADEMPIERE__AD_STORAGEPROVIDER.URL` |  |  |
| `USERNAME` | `ADEMPIERE__AD_STORAGEPROVIDER.USERNAME` |  |  |
| `ISDEFAULT` | `ADEMPIERE__AD_STORAGEPROVIDER.ISDEFAULT` |  |  |
