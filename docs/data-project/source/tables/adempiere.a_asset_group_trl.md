---
title: "ADEMPIERE.A_ASSET_GROUP_TRL"
order: 366
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.ba84b1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.A_ASSET_GROUP_TRL

<!-- ekos:manual id="source-adempiere.a_asset_group_trl" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `A_ASSET_GROUP_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.A_ASSET_GROUP.A_ASSET_GROUP_ID](../../source/tables/adempiere.a_asset_group.md) |  |  |  |
| 2 | `A_ASSET_GROUP_TRL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 4 | `AD_LANGUAGE` | `VARCHAR2(6 CHAR)` | NOT NULL |  | PK | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) |  |  |  |
| 5 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 8 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 9 | `HELP` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 10 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `ISTRANSLATED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 13 | `UPDATED` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 14 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.A_ASSET_GROUP](../../source/tables/adempiere.a_asset_group.md) | A_ASSET_GROUP_ID → A_ASSET_GROUP_ID | AASSETGROUP_AASSETGROUPTRL |
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_AASSETGROUPTRL |
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGUAGE_AASSETGROUPTRL |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_AASSETGROUPTRL |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | CREATEDBY → AD_USER_ID | CREATEDBY_AASSETGROUPTRL |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_AASSETGROUPTRL |

```mermaid
erDiagram
  ADEMPIERE_A_ASSET_GROUP_TRL {
    NUMBER A_ASSET_GROUP_ID PK,FK
    VARCHAR2 A_ASSET_GROUP_TRL_UU
    NUMBER AD_CLIENT_ID FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    DATE CREATED
    NUMBER CREATEDBY FK
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    CHAR ISACTIVE
    CHAR ISTRANSLATED
    VARCHAR2 NAME
    DATE UPDATED
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_A_ASSET_GROUP {
    NUMBER A_ASSET_GROUP_ID PK
    NUMBER A_ASSET_CLASS_ID FK
    NUMBER A_ASSET_TYPE_ID FK
  }
  ADEMPIERE_AD_CLIENT {
    NUMBER AD_CLIENT_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_PASSWORDRULE_ID FK
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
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
  ADEMPIERE_A_ASSET_GROUP_TRL }o--|| ADEMPIERE_A_ASSET_GROUP : "A_ASSET_GROUP_ID"
  ADEMPIERE_A_ASSET_GROUP_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_A_ASSET_GROUP_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_A_ASSET_GROUP_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_A_ASSET_GROUP_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_A_ASSET_GROUP_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_CLIENT }o--o| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_AD_LANGUAGE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_LANGUAGE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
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
| Bronze table | `bronze_idem_ADEMPIERE.A_ASSET_GROUP_TRL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__A_ASSET_GROUP_TRL](../../target/silver/tables/adempiere__a_asset_group_trl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `A_ASSET_GROUP_ID` | `ADEMPIERE__A_ASSET_GROUP_TRL.A_ASSET_GROUP_ID` |  |  |
| `A_ASSET_GROUP_TRL_UU` | `ADEMPIERE__A_ASSET_GROUP_TRL.A_ASSET_GROUP_TRL_UU` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__A_ASSET_GROUP_TRL.AD_CLIENT_ID` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__A_ASSET_GROUP_TRL.AD_LANGUAGE` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__A_ASSET_GROUP_TRL.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__A_ASSET_GROUP_TRL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__A_ASSET_GROUP_TRL.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__A_ASSET_GROUP_TRL.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__A_ASSET_GROUP_TRL.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__A_ASSET_GROUP_TRL.ISACTIVE` |  |  |
| `ISTRANSLATED` | `ADEMPIERE__A_ASSET_GROUP_TRL.ISTRANSLATED` |  |  |
| `NAME` | `ADEMPIERE__A_ASSET_GROUP_TRL.NAME` |  |  |
| `UPDATED` | `ADEMPIERE__A_ASSET_GROUP_TRL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__A_ASSET_GROUP_TRL.UPDATEDBY` |  |  |
