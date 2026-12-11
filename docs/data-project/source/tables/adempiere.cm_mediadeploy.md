---
title: "ADEMPIERE.CM_MEDIADEPLOY"
order: 435
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a8de26
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.CM_MEDIADEPLOY

<!-- ekos:manual id="source-adempiere.cm_mediadeploy" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `CM_MEDIADEPLOY_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `CM_MEDIA_SERVER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.CM_MEDIA_SERVER.CM_MEDIA_SERVER_ID](../../source/tables/adempiere.cm_media_server.md) |  |  |  |
| 10 | `CM_MEDIA_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.CM_MEDIA.CM_MEDIA_ID](../../source/tables/adempiere.cm_media.md) |  |  |  |
| 11 | `ISDEPLOYED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `LASTSYNCHRONIZED` | `DATE` | null |  |  |  |  |  |  |
| 13 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 14 | `CM_MEDIADEPLOY_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.CM_MEDIA_SERVER](../../source/tables/adempiere.cm_media_server.md) | CM_MEDIA_SERVER_ID → CM_MEDIA_SERVER_ID | CMMEDIASERVER_CMMEDIADEPLOY |
| → references | [ADEMPIERE.CM_MEDIA](../../source/tables/adempiere.cm_media.md) | CM_MEDIA_ID → CM_MEDIA_ID | CMMEDIA_CMMEDIADEPLOY |

```mermaid
erDiagram
  ADEMPIERE_CM_MEDIADEPLOY {
    NUMBER CM_MEDIADEPLOY_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER CM_MEDIA_SERVER_ID FK
    NUMBER CM_MEDIA_ID FK
    CHAR ISDEPLOYED
    DATE LASTSYNCHRONIZED
    VARCHAR2 DESCRIPTION
    VARCHAR2 CM_MEDIADEPLOY_UU
  }
  ADEMPIERE_CM_MEDIA_SERVER {
    NUMBER CM_MEDIA_SERVER_ID PK
    NUMBER CM_WEBPROJECT_ID FK
  }
  ADEMPIERE_CM_MEDIA {
    NUMBER CM_MEDIA_ID PK
    NUMBER CM_WEBPROJECT_ID FK
    NUMBER AD_IMAGE_ID FK
  }
  ADEMPIERE_CM_MEDIADEPLOY }o--|| ADEMPIERE_CM_MEDIA_SERVER : "CM_MEDIA_SERVER_ID"
  ADEMPIERE_CM_MEDIADEPLOY }o--|| ADEMPIERE_CM_MEDIA : "CM_MEDIA_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.CM_MEDIADEPLOY` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__CM_MEDIADEPLOY](../../target/silver/tables/adempiere__cm_mediadeploy.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `CM_MEDIADEPLOY_ID` | `ADEMPIERE__CM_MEDIADEPLOY.CM_MEDIADEPLOY_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__CM_MEDIADEPLOY.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__CM_MEDIADEPLOY.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__CM_MEDIADEPLOY.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__CM_MEDIADEPLOY.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__CM_MEDIADEPLOY.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__CM_MEDIADEPLOY.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__CM_MEDIADEPLOY.UPDATEDBY` |  |  |
| `CM_MEDIA_SERVER_ID` | `ADEMPIERE__CM_MEDIADEPLOY.CM_MEDIA_SERVER_ID` |  |  |
| `CM_MEDIA_ID` | `ADEMPIERE__CM_MEDIADEPLOY.CM_MEDIA_ID` |  |  |
| `ISDEPLOYED` | `ADEMPIERE__CM_MEDIADEPLOY.ISDEPLOYED` |  |  |
| `LASTSYNCHRONIZED` | `ADEMPIERE__CM_MEDIADEPLOY.LASTSYNCHRONIZED` |  |  |
| `DESCRIPTION` | `ADEMPIERE__CM_MEDIADEPLOY.DESCRIPTION` |  |  |
| `CM_MEDIADEPLOY_UU` | `ADEMPIERE__CM_MEDIADEPLOY.CM_MEDIADEPLOY_UU` |  |  |
