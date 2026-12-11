---
title: "ADEMPIERE.CM_MEDIA_SERVER"
order: 436
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.af2843
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.CM_MEDIA_SERVER

<!-- ekos:manual id="source-adempiere.cm_media_server" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `CM_MEDIA_SERVER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `CM_WEBPROJECT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.CM_WEBPROJECT.CM_WEBPROJECT_ID](../../source/tables/adempiere.cm_webproject.md) |  |  |  |
| 13 | `ISPASSIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `URL` | `VARCHAR2(120 CHAR)` | null |  |  |  |  |  |  |
| 15 | `IP_ADDRESS` | `VARCHAR2(20 CHAR)` | null |  |  |  |  | postaladdress |  |
| 16 | `USERNAME` | `VARCHAR2(40 CHAR)` | null |  |  |  |  |  |  |
| 17 | `PASSWORD` | `VARCHAR2(40 CHAR)` | null |  |  |  |  | credential |  |
| 18 | `FOLDER` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 19 | `CM_MEDIA_SERVER_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.CM_WEBPROJECT](../../source/tables/adempiere.cm_webproject.md) | CM_WEBPROJECT_ID → CM_WEBPROJECT_ID | CMWEBPROJECT_CMMEDIASERVER |
| ← referenced by | [ADEMPIERE.CM_MEDIADEPLOY](../../source/tables/adempiere.cm_mediadeploy.md) | CM_MEDIA_SERVER_ID → CM_MEDIA_SERVER_ID | CMMEDIASERVER_CMMEDIADEPLOY |

```mermaid
erDiagram
  ADEMPIERE_CM_MEDIA_SERVER {
    NUMBER CM_MEDIA_SERVER_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR ISACTIVE
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    NUMBER CM_WEBPROJECT_ID FK
    CHAR ISPASSIVE
    VARCHAR2 URL
    VARCHAR2 IP_ADDRESS
    VARCHAR2 USERNAME
    VARCHAR2 PASSWORD
    VARCHAR2 FOLDER
    VARCHAR2 CM_MEDIA_SERVER_UU
  }
  ADEMPIERE_CM_WEBPROJECT {
    NUMBER CM_WEBPROJECT_ID PK
    NUMBER AD_TREECMC_ID FK
    NUMBER AD_TREECMS_ID FK
    NUMBER AD_TREECMM_ID FK
    NUMBER AD_TREECMT_ID FK
  }
  ADEMPIERE_CM_MEDIADEPLOY {
    NUMBER CM_MEDIADEPLOY_ID PK
    NUMBER CM_MEDIA_SERVER_ID FK
    NUMBER CM_MEDIA_ID FK
  }
  ADEMPIERE_CM_MEDIA_SERVER }o--|| ADEMPIERE_CM_WEBPROJECT : "CM_WEBPROJECT_ID"
  ADEMPIERE_CM_MEDIADEPLOY }o--|| ADEMPIERE_CM_MEDIA_SERVER : "CM_MEDIA_SERVER_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.CM_MEDIA_SERVER` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__CM_MEDIA_SERVER](../../target/silver/tables/adempiere__cm_media_server.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `CM_MEDIA_SERVER_ID` | `ADEMPIERE__CM_MEDIA_SERVER.CM_MEDIA_SERVER_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__CM_MEDIA_SERVER.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__CM_MEDIA_SERVER.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__CM_MEDIA_SERVER.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__CM_MEDIA_SERVER.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__CM_MEDIA_SERVER.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__CM_MEDIA_SERVER.UPDATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__CM_MEDIA_SERVER.ISACTIVE` |  |  |
| `NAME` | `ADEMPIERE__CM_MEDIA_SERVER.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__CM_MEDIA_SERVER.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__CM_MEDIA_SERVER.HELP` |  |  |
| `CM_WEBPROJECT_ID` | `ADEMPIERE__CM_MEDIA_SERVER.CM_WEBPROJECT_ID` |  |  |
| `ISPASSIVE` | `ADEMPIERE__CM_MEDIA_SERVER.ISPASSIVE` |  |  |
| `URL` | `ADEMPIERE__CM_MEDIA_SERVER.URL` |  |  |
| `IP_ADDRESS` | `ADEMPIERE__CM_MEDIA_SERVER.IP_ADDRESS` |  |  |
| `USERNAME` | `ADEMPIERE__CM_MEDIA_SERVER.USERNAME` |  |  |
| `PASSWORD` | `ADEMPIERE__CM_MEDIA_SERVER.PASSWORD` |  |  |
| `FOLDER` | `ADEMPIERE__CM_MEDIA_SERVER.FOLDER` |  |  |
| `CM_MEDIA_SERVER_UU` | `ADEMPIERE__CM_MEDIA_SERVER.CM_MEDIA_SERVER_UU` |  |  |
