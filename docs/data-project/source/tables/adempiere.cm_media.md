---
title: "ADEMPIERE.CM_MEDIA"
order: 434
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.1472a6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.CM_MEDIA

<!-- ekos:manual id="source-adempiere.cm_media" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `CM_MEDIA_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `MEDIATYPE` | `CHAR(3)` | null |  |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 12 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 13 | `ISSUMMARY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `CM_WEBPROJECT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.CM_WEBPROJECT.CM_WEBPROJECT_ID](../../source/tables/adempiere.cm_webproject.md) |  |  |  |
| 15 | `AD_IMAGE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_IMAGE.AD_IMAGE_ID](../../source/tables/adempiere.ad_image.md) |  |  |  |
| 16 | `CONTENTTEXT` | `CLOB` | null |  |  |  |  |  |  |
| 17 | `DIRECTDEPLOY` | `CHAR(1)` | null |  |  |  |  |  |  |
| 18 | `CM_MEDIA_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_IMAGE](../../source/tables/adempiere.ad_image.md) | AD_IMAGE_ID → AD_IMAGE_ID | ADIMAGE_CMMEDIA |
| → references | [ADEMPIERE.CM_WEBPROJECT](../../source/tables/adempiere.cm_webproject.md) | CM_WEBPROJECT_ID → CM_WEBPROJECT_ID | CMWEBPROJECT_CMMEDIA |
| ← referenced by | [ADEMPIERE.CM_ACCESSMEDIA](../../source/tables/adempiere.cm_accessmedia.md) | CM_MEDIA_ID → CM_MEDIA_ID | CMMEDIA_CMACCESSMEDIA |
| ← referenced by | [ADEMPIERE.CM_AD](../../source/tables/adempiere.cm_ad.md) | CM_MEDIA_ID → CM_MEDIA_ID | CMMEDIA_CMAD |
| ← referenced by | [ADEMPIERE.CM_MEDIADEPLOY](../../source/tables/adempiere.cm_mediadeploy.md) | CM_MEDIA_ID → CM_MEDIA_ID | CMMEDIA_CMMEDIADEPLOY |

```mermaid
erDiagram
  ADEMPIERE_CM_MEDIA {
    NUMBER CM_MEDIA_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR MEDIATYPE
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    CHAR ISSUMMARY
    NUMBER CM_WEBPROJECT_ID FK
    NUMBER AD_IMAGE_ID FK
    CLOB CONTENTTEXT
    CHAR DIRECTDEPLOY
    VARCHAR2 CM_MEDIA_UU
  }
  ADEMPIERE_AD_IMAGE {
    NUMBER AD_IMAGE_ID PK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_STORAGEPROVIDER_ID FK
  }
  ADEMPIERE_CM_WEBPROJECT {
    NUMBER CM_WEBPROJECT_ID PK
    NUMBER AD_TREECMC_ID FK
    NUMBER AD_TREECMS_ID FK
    NUMBER AD_TREECMM_ID FK
    NUMBER AD_TREECMT_ID FK
  }
  ADEMPIERE_CM_ACCESSMEDIA {
    NUMBER CM_MEDIA_ID PK,FK
    NUMBER CM_ACCESSPROFILE_ID PK,FK
  }
  ADEMPIERE_CM_AD {
    NUMBER CM_AD_ID PK
    NUMBER CM_AD_CAT_ID FK
    NUMBER CM_MEDIA_ID FK
  }
  ADEMPIERE_CM_MEDIADEPLOY {
    NUMBER CM_MEDIADEPLOY_ID PK
    NUMBER CM_MEDIA_SERVER_ID FK
    NUMBER CM_MEDIA_ID FK
  }
  ADEMPIERE_CM_MEDIA }o--o| ADEMPIERE_AD_IMAGE : "AD_IMAGE_ID"
  ADEMPIERE_CM_MEDIA }o--|| ADEMPIERE_CM_WEBPROJECT : "CM_WEBPROJECT_ID"
  ADEMPIERE_CM_ACCESSMEDIA }o--|| ADEMPIERE_CM_MEDIA : "CM_MEDIA_ID"
  ADEMPIERE_CM_AD }o--|| ADEMPIERE_CM_MEDIA : "CM_MEDIA_ID"
  ADEMPIERE_CM_MEDIADEPLOY }o--|| ADEMPIERE_CM_MEDIA : "CM_MEDIA_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.CM_MEDIA` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__CM_MEDIA](../../target/silver/tables/adempiere__cm_media.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `CM_MEDIA_ID` | `ADEMPIERE__CM_MEDIA.CM_MEDIA_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__CM_MEDIA.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__CM_MEDIA.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__CM_MEDIA.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__CM_MEDIA.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__CM_MEDIA.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__CM_MEDIA.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__CM_MEDIA.UPDATEDBY` |  |  |
| `MEDIATYPE` | `ADEMPIERE__CM_MEDIA.MEDIATYPE` |  |  |
| `NAME` | `ADEMPIERE__CM_MEDIA.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__CM_MEDIA.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__CM_MEDIA.HELP` |  |  |
| `ISSUMMARY` | `ADEMPIERE__CM_MEDIA.ISSUMMARY` |  |  |
| `CM_WEBPROJECT_ID` | `ADEMPIERE__CM_MEDIA.CM_WEBPROJECT_ID` |  |  |
| `AD_IMAGE_ID` | `ADEMPIERE__CM_MEDIA.AD_IMAGE_ID` |  |  |
| `CONTENTTEXT` | `ADEMPIERE__CM_MEDIA.CONTENTTEXT` |  |  |
| `DIRECTDEPLOY` | `ADEMPIERE__CM_MEDIA.DIRECTDEPLOY` |  |  |
| `CM_MEDIA_UU` | `ADEMPIERE__CM_MEDIA.CM_MEDIA_UU` |  |  |
