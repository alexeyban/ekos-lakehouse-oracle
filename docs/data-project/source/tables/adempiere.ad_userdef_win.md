---
title: "ADEMPIERE.AD_USERDEF_WIN"
order: 306
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.d5ef97
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_USERDEF_WIN

<!-- ekos:manual id="source-adempiere.ad_userdef_win" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_USERDEF_WIN_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `AD_ROLE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_ROLE.AD_ROLE_ID](../../source/tables/adempiere.ad_role.md) |  |  |  |
| 10 | `AD_USER_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 11 | `AD_WINDOW_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_WINDOW.AD_WINDOW_ID](../../source/tables/adempiere.ad_window.md) |  |  |  |
| 12 | `NAME` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 13 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 14 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 15 | `AD_LANGUAGE` | `VARCHAR2(6 CHAR)` | null |  |  | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) |  |  |  |
| 16 | `ISDEFAULT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 17 | `ISREADONLY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 18 | `ISUSERUPDATEABLE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 19 | `AD_USERDEF_WIN_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGU_ADUSERDEFWIN |
| → references | [ADEMPIERE.AD_ROLE](../../source/tables/adempiere.ad_role.md) | AD_ROLE_ID → AD_ROLE_ID | ADROLE_ADUSERDEFWIN |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADUSERDEFWIN |
| → references | [ADEMPIERE.AD_WINDOW](../../source/tables/adempiere.ad_window.md) | AD_WINDOW_ID → AD_WINDOW_ID | ADWINDOW_ADUSERDEFWIN |
| ← referenced by | [ADEMPIERE.AD_USERDEF_TAB](../../source/tables/adempiere.ad_userdef_tab.md) | AD_USERDEF_WIN_ID → AD_USERDEF_WIN_ID | ADUSERDEFWIN_ADUSERDEFTAB |

```mermaid
erDiagram
  ADEMPIERE_AD_USERDEF_WIN {
    NUMBER AD_USERDEF_WIN_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_ROLE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_WINDOW_ID FK
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    VARCHAR2 AD_LANGUAGE FK
    CHAR ISDEFAULT
    CHAR ISREADONLY
    CHAR ISUSERUPDATEABLE
    VARCHAR2 AD_USERDEF_WIN_UU
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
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
  ADEMPIERE_AD_WINDOW {
    NUMBER AD_WINDOW_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_IMAGE_ID FK
    NUMBER AD_COLOR_ID FK
  }
  ADEMPIERE_AD_USERDEF_TAB {
    NUMBER AD_USERDEF_TAB_ID PK
    NUMBER AD_USERDEF_WIN_ID FK
    NUMBER AD_TAB_ID FK
    NUMBER AD_PROCESS_ID FK
  }
  ADEMPIERE_AD_USERDEF_WIN }o--o| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_AD_USERDEF_WIN }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_USERDEF_WIN }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_USERDEF_WIN }o--|| ADEMPIERE_AD_WINDOW : "AD_WINDOW_ID"
  ADEMPIERE_AD_ROLE }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_AD_USERDEF_TAB }o--|| ADEMPIERE_AD_USERDEF_WIN : "AD_USERDEF_WIN_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_USERDEF_WIN` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_USERDEF_WIN](../../target/silver/tables/adempiere__ad_userdef_win.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_USERDEF_WIN_ID` | `ADEMPIERE__AD_USERDEF_WIN.AD_USERDEF_WIN_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_USERDEF_WIN.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_USERDEF_WIN.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_USERDEF_WIN.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_USERDEF_WIN.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_USERDEF_WIN.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_USERDEF_WIN.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_USERDEF_WIN.UPDATEDBY` |  |  |
| `AD_ROLE_ID` | `ADEMPIERE__AD_USERDEF_WIN.AD_ROLE_ID` |  |  |
| `AD_USER_ID` | `ADEMPIERE__AD_USERDEF_WIN.AD_USER_ID` |  |  |
| `AD_WINDOW_ID` | `ADEMPIERE__AD_USERDEF_WIN.AD_WINDOW_ID` |  |  |
| `NAME` | `ADEMPIERE__AD_USERDEF_WIN.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_USERDEF_WIN.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__AD_USERDEF_WIN.HELP` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__AD_USERDEF_WIN.AD_LANGUAGE` |  |  |
| `ISDEFAULT` | `ADEMPIERE__AD_USERDEF_WIN.ISDEFAULT` |  |  |
| `ISREADONLY` | `ADEMPIERE__AD_USERDEF_WIN.ISREADONLY` |  |  |
| `ISUSERUPDATEABLE` | `ADEMPIERE__AD_USERDEF_WIN.ISUSERUPDATEABLE` |  |  |
| `AD_USERDEF_WIN_UU` | `ADEMPIERE__AD_USERDEF_WIN.AD_USERDEF_WIN_UU` |  |  |
