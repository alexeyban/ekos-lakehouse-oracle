---
title: "ADEMPIERE.AD_MODELGENERATORTEMPLATE"
order: 179
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.d9710f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_MODELGENERATORTEMPLATE

<!-- ekos:manual id="source-adempiere.ad_modelgeneratortemplate" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 2 | `AD_MODELGENERATORTEMPLATE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 3 | `AD_MODELGENERATORTEMPLATE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 5 | `COLUMNENTITYTYPE` | `VARCHAR2(20 CHAR)` | null | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 8 | `FOLDER` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 9 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `PACKAGENAME` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 12 | `TABLEENTITYTYPE` | `VARCHAR2(20 CHAR)` | null | yes |  |  |  |  |  |
| 13 | `TABLENAME` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 14 | `UPDATED` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 15 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_ADMODELGENERATORTEMPL |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADMODELGENERATORTEMPLATE |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | CREATEDBY → AD_USER_ID | CREATEDBY_ADMODELGENERATORTEMP |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_ADMODELGENERATORTEMP |

```mermaid
erDiagram
  ADEMPIERE_AD_MODELGENERATORTEMPLATE {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_MODELGENERATORTEMPLATE_ID PK
    VARCHAR2 AD_MODELGENERATORTEMPLATE_UU
    NUMBER AD_ORG_ID FK
    VARCHAR2 COLUMNENTITYTYPE
    DATE CREATED
    NUMBER CREATEDBY FK
    VARCHAR2 FOLDER
    CHAR ISACTIVE
    VARCHAR2 NAME
    VARCHAR2 PACKAGENAME
    VARCHAR2 TABLEENTITYTYPE
    VARCHAR2 TABLENAME
    DATE UPDATED
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_AD_CLIENT {
    NUMBER AD_CLIENT_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_PASSWORDRULE_ID FK
  }
  ADEMPIERE_AD_ORG {
    NUMBER AD_ORG_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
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
  ADEMPIERE_AD_MODELGENERATORTEMPLATE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_MODELGENERATORTEMPLATE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_MODELGENERATORTEMPLATE }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_MODELGENERATORTEMPLATE }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_MODELGENERATORTEMPLATE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_MODELGENERATORTEMPLATE](../../target/silver/tables/adempiere__ad_modelgeneratortemplate.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_MODELGENERATORTEMPLATE.AD_CLIENT_ID` |  |  |
| `AD_MODELGENERATORTEMPLATE_ID` | `ADEMPIERE__AD_MODELGENERATORTEMPLATE.AD_MODELGENERATORTEMPLATE_ID` |  |  |
| `AD_MODELGENERATORTEMPLATE_UU` | `ADEMPIERE__AD_MODELGENERATORTEMPLATE.AD_MODELGENERATORTEMPLATE_UU` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_MODELGENERATORTEMPLATE.AD_ORG_ID` |  |  |
| `COLUMNENTITYTYPE` | `ADEMPIERE__AD_MODELGENERATORTEMPLATE.COLUMNENTITYTYPE` |  |  |
| `CREATED` | `ADEMPIERE__AD_MODELGENERATORTEMPLATE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_MODELGENERATORTEMPLATE.CREATEDBY` |  |  |
| `FOLDER` | `ADEMPIERE__AD_MODELGENERATORTEMPLATE.FOLDER` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_MODELGENERATORTEMPLATE.ISACTIVE` |  |  |
| `NAME` | `ADEMPIERE__AD_MODELGENERATORTEMPLATE.NAME` |  |  |
| `PACKAGENAME` | `ADEMPIERE__AD_MODELGENERATORTEMPLATE.PACKAGENAME` |  |  |
| `TABLEENTITYTYPE` | `ADEMPIERE__AD_MODELGENERATORTEMPLATE.TABLEENTITYTYPE` |  |  |
| `TABLENAME` | `ADEMPIERE__AD_MODELGENERATORTEMPLATE.TABLENAME` |  |  |
| `UPDATED` | `ADEMPIERE__AD_MODELGENERATORTEMPLATE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_MODELGENERATORTEMPLATE.UPDATEDBY` |  |  |
