---
title: "ADEMPIERE.AD_USERDEF_THEME"
order: 304
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.884a0b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_USERDEF_THEME

<!-- ekos:manual id="source-adempiere.ad_userdef_theme" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 3 | `AD_ROLE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_ROLE.AD_ROLE_ID](../../source/tables/adempiere.ad_role.md) |  |  |  |
| 4 | `AD_USER_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 5 | `AD_USERDEF_THEME_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 6 | `AD_USERDEF_THEME_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 7 | `CREATED` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 8 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 9 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 10 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `THEME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 13 | `UPDATED` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 14 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 15 | `STYLESHEET` | `VARCHAR2(512 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_ADUSERDEFTHEME |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADUSERDEFTHEME |
| → references | [ADEMPIERE.AD_ROLE](../../source/tables/adempiere.ad_role.md) | AD_ROLE_ID → AD_ROLE_ID | ADROLE_ADUSERDEFTHEME |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADUSERDEFTHEME |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | CREATEDBY → AD_USER_ID | CREATEDBY_ADUSERDEFTHEME |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_ADUSERDEFTHEME |
| ← referenced by | [ADEMPIERE.AD_USERDEF_THEME_DETAIL](../../source/tables/adempiere.ad_userdef_theme_detail.md) | AD_USERDEF_THEME_ID → AD_USERDEF_THEME_ID | ADUSERDEFTHEME_ADUSERDEFTHEMEDETAIL |

```mermaid
erDiagram
  ADEMPIERE_AD_USERDEF_THEME {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_ROLE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_USERDEF_THEME_ID PK
    VARCHAR2 AD_USERDEF_THEME_UU
    DATE CREATED
    NUMBER CREATEDBY FK
    VARCHAR2 DESCRIPTION
    CHAR ISACTIVE
    VARCHAR2 NAME
    VARCHAR2 THEME
    DATE UPDATED
    NUMBER UPDATEDBY FK
    VARCHAR2 STYLESHEET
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
  ADEMPIERE_AD_ROLE {
    NUMBER AD_ROLE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER AD_TREE_MENU_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER AD_TREE_ORG_ID FK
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
  ADEMPIERE_AD_USERDEF_THEME_DETAIL {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_USERDEF_THEME_DETAIL_ID PK
    NUMBER AD_USERDEF_THEME_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_AD_USERDEF_THEME }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USERDEF_THEME }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USERDEF_THEME }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_USERDEF_THEME }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_USERDEF_THEME }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_USERDEF_THEME }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_ROLE }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_ROLE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_ROLE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_AD_USERDEF_THEME_DETAIL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USERDEF_THEME_DETAIL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USERDEF_THEME_DETAIL }o--|| ADEMPIERE_AD_USERDEF_THEME : "AD_USERDEF_THEME_ID"
  ADEMPIERE_AD_USERDEF_THEME_DETAIL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_USERDEF_THEME_DETAIL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_USERDEF_THEME` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_USERDEF_THEME](../../target/silver/tables/adempiere__ad_userdef_theme.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_USERDEF_THEME.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_USERDEF_THEME.AD_ORG_ID` |  |  |
| `AD_ROLE_ID` | `ADEMPIERE__AD_USERDEF_THEME.AD_ROLE_ID` |  |  |
| `AD_USER_ID` | `ADEMPIERE__AD_USERDEF_THEME.AD_USER_ID` |  |  |
| `AD_USERDEF_THEME_ID` | `ADEMPIERE__AD_USERDEF_THEME.AD_USERDEF_THEME_ID` |  |  |
| `AD_USERDEF_THEME_UU` | `ADEMPIERE__AD_USERDEF_THEME.AD_USERDEF_THEME_UU` |  |  |
| `CREATED` | `ADEMPIERE__AD_USERDEF_THEME.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_USERDEF_THEME.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_USERDEF_THEME.DESCRIPTION` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_USERDEF_THEME.ISACTIVE` |  |  |
| `NAME` | `ADEMPIERE__AD_USERDEF_THEME.NAME` |  |  |
| `THEME` | `ADEMPIERE__AD_USERDEF_THEME.THEME` |  |  |
| `UPDATED` | `ADEMPIERE__AD_USERDEF_THEME.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_USERDEF_THEME.UPDATEDBY` |  |  |
| `STYLESHEET` | `ADEMPIERE__AD_USERDEF_THEME.STYLESHEET` |  |  |
