---
title: "ADEMPIERE.CM_AD"
order: 415
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a8661c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.CM_AD

<!-- ekos:manual id="source-adempiere.cm_ad" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `CM_AD_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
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
| 12 | `CM_AD_CAT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.CM_AD_CAT.CM_AD_CAT_ID](../../source/tables/adempiere.cm_ad_cat.md) |  |  |  |
| 13 | `CM_MEDIA_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.CM_MEDIA.CM_MEDIA_ID](../../source/tables/adempiere.cm_media.md) |  |  |  |
| 14 | `TARGETURL` | `VARCHAR2(120 CHAR)` | null |  |  |  |  |  |  |
| 15 | `TARGET_FRAME` | `VARCHAR2(20 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 16 | `ACTUALCLICK` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 17 | `MAXCLICK` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 18 | `ACTUALIMPRESSION` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 19 | `MAXIMPRESSION` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 20 | `STARTIMPRESSION` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 21 | `STARTDATE` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 22 | `ENDDATE` | `DATE` | null |  |  |  |  |  |  |
| 23 | `CONTENTHTML` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 24 | `ISADFLAG` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 25 | `ISLOGGED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 26 | `CM_AD_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.CM_AD_CAT](../../source/tables/adempiere.cm_ad_cat.md) | CM_AD_CAT_ID → CM_AD_CAT_ID | CMADCAT_CMAD |
| → references | [ADEMPIERE.CM_MEDIA](../../source/tables/adempiere.cm_media.md) | CM_MEDIA_ID → CM_MEDIA_ID | CMMEDIA_CMAD |

```mermaid
erDiagram
  ADEMPIERE_CM_AD {
    NUMBER CM_AD_ID PK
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
    NUMBER CM_AD_CAT_ID FK
    NUMBER CM_MEDIA_ID FK
    VARCHAR2 TARGETURL
    VARCHAR2 TARGET_FRAME
    NUMBER ACTUALCLICK
    NUMBER MAXCLICK
    NUMBER ACTUALIMPRESSION
    NUMBER MAXIMPRESSION
    NUMBER STARTIMPRESSION
    DATE STARTDATE
    DATE ENDDATE
    VARCHAR2 CONTENTHTML
    CHAR ISADFLAG
    CHAR ISLOGGED
    VARCHAR2 CM_AD_UU
  }
  ADEMPIERE_CM_AD_CAT {
    NUMBER CM_AD_CAT_ID PK
    NUMBER CM_WEBPROJECT_ID FK
  }
  ADEMPIERE_CM_MEDIA {
    NUMBER CM_MEDIA_ID PK
    NUMBER CM_WEBPROJECT_ID FK
    NUMBER AD_IMAGE_ID FK
  }
  ADEMPIERE_CM_AD }o--|| ADEMPIERE_CM_AD_CAT : "CM_AD_CAT_ID"
  ADEMPIERE_CM_AD }o--|| ADEMPIERE_CM_MEDIA : "CM_MEDIA_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.CM_AD` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__CM_AD](../../target/silver/tables/adempiere__cm_ad.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `CM_AD_ID` | `ADEMPIERE__CM_AD.CM_AD_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__CM_AD.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__CM_AD.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__CM_AD.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__CM_AD.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__CM_AD.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__CM_AD.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__CM_AD.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__CM_AD.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__CM_AD.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__CM_AD.HELP` |  |  |
| `CM_AD_CAT_ID` | `ADEMPIERE__CM_AD.CM_AD_CAT_ID` |  |  |
| `CM_MEDIA_ID` | `ADEMPIERE__CM_AD.CM_MEDIA_ID` |  |  |
| `TARGETURL` | `ADEMPIERE__CM_AD.TARGETURL` |  |  |
| `TARGET_FRAME` | `ADEMPIERE__CM_AD.TARGET_FRAME` |  |  |
| `ACTUALCLICK` | `ADEMPIERE__CM_AD.ACTUALCLICK` |  |  |
| `MAXCLICK` | `ADEMPIERE__CM_AD.MAXCLICK` |  |  |
| `ACTUALIMPRESSION` | `ADEMPIERE__CM_AD.ACTUALIMPRESSION` |  |  |
| `MAXIMPRESSION` | `ADEMPIERE__CM_AD.MAXIMPRESSION` |  |  |
| `STARTIMPRESSION` | `ADEMPIERE__CM_AD.STARTIMPRESSION` |  |  |
| `STARTDATE` | `ADEMPIERE__CM_AD.STARTDATE` |  |  |
| `ENDDATE` | `ADEMPIERE__CM_AD.ENDDATE` |  |  |
| `CONTENTHTML` | `ADEMPIERE__CM_AD.CONTENTHTML` |  |  |
| `ISADFLAG` | `ADEMPIERE__CM_AD.ISADFLAG` |  |  |
| `ISLOGGED` | `ADEMPIERE__CM_AD.ISLOGGED` |  |  |
| `CM_AD_UU` | `ADEMPIERE__CM_AD.CM_AD_UU` |  |  |
