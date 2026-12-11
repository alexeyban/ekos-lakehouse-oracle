---
title: "ADEMPIERE.AD_USERDEF_INFO"
order: 298
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.62da04
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_USERDEF_INFO

<!-- ekos:manual id="source-adempiere.ad_userdef_info" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_USERDEF_INFO_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `AD_ROLE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_ROLE.AD_ROLE_ID](../../source/tables/adempiere.ad_role.md) |  |  |  |
| 10 | `AD_USER_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 11 | `AD_INFOWINDOW_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_INFOWINDOW.AD_INFOWINDOW_ID](../../source/tables/adempiere.ad_infowindow.md) |  |  |  |
| 12 | `NAME` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 13 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 14 | `HELP` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 15 | `AD_LANGUAGE` | `VARCHAR2(6 CHAR)` | null | yes |  | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) |  |  |  |
| 16 | `AD_USERDEF_INFO_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 17 | `ISSHOWINDASHBOARD` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 18 | `SEQNO` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 19 | `IMAGEURL` | `VARCHAR2(120 CHAR)` | null | yes |  |  |  |  |  |
| 20 | `AD_WINDOW_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_WINDOW.AD_WINDOW_ID](../../source/tables/adempiere.ad_window.md) |  |  |  |
| 21 | `PO_WINDOW_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_WINDOW.AD_WINDOW_ID](../../source/tables/adempiere.ad_window.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_INFOWINDOW](../../source/tables/adempiere.ad_infowindow.md) | AD_INFOWINDOW_ID → AD_INFOWINDOW_ID | ADINFOWINDOW_ADUSERDEFINFO |
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGU_ADUSERDEFINFO |
| → references | [ADEMPIERE.AD_ROLE](../../source/tables/adempiere.ad_role.md) | AD_ROLE_ID → AD_ROLE_ID | ADROLE_ADUSERDEFINFO |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADUSERDEFINFO |
| → references | [ADEMPIERE.AD_WINDOW](../../source/tables/adempiere.ad_window.md) | AD_WINDOW_ID → AD_WINDOW_ID | ADWINDOW_ADUSERDEFINFO |
| → references | [ADEMPIERE.AD_WINDOW](../../source/tables/adempiere.ad_window.md) | PO_WINDOW_ID → AD_WINDOW_ID | POWINDOW_ADUSERDEFINFO |
| ← referenced by | [ADEMPIERE.AD_USERDEF_INFO_COLUMN](../../source/tables/adempiere.ad_userdef_info_column.md) | AD_USERDEF_INFO_ID → AD_USERDEF_INFO_ID | ADUSERDEFINFO_ADUSERDEFINFOCOL |
| ← referenced by | [ADEMPIERE.AD_USERDEF_INFO_RELATED](../../source/tables/adempiere.ad_userdef_info_related.md) | AD_USERDEF_INFO_ID → AD_USERDEF_INFO_ID | ADUSERDEFINFO_ADUSERDEFINFOREL |

```mermaid
erDiagram
  ADEMPIERE_AD_USERDEF_INFO {
    NUMBER AD_USERDEF_INFO_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_ROLE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_INFOWINDOW_ID FK
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    VARCHAR2 AD_LANGUAGE FK
    VARCHAR2 AD_USERDEF_INFO_UU
    CHAR ISSHOWINDASHBOARD
    NUMBER SEQNO
    VARCHAR2 IMAGEURL
    NUMBER AD_WINDOW_ID FK
    NUMBER PO_WINDOW_ID FK
  }
  ADEMPIERE_AD_INFOWINDOW {
    NUMBER AD_INFOWINDOW_ID PK
    NUMBER AD_TABLE_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_CTXHELP_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER PO_WINDOW_ID FK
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
  ADEMPIERE_AD_USERDEF_INFO_COLUMN {
    NUMBER AD_USERDEF_INFO_COLUMN_ID PK
    NUMBER AD_INFOCOLUMN_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER AD_FIELDSTYLE_ID FK
    NUMBER AD_USERDEF_INFO_ID FK
  }
  ADEMPIERE_AD_USERDEF_INFO_RELATED {
    NUMBER AD_USERDEF_INFO_RELATED_ID PK
    NUMBER AD_USERDEF_INFO_ID FK
    NUMBER AD_INFORELATED_ID FK
  }
  ADEMPIERE_AD_USERDEF_INFO }o--|| ADEMPIERE_AD_INFOWINDOW : "AD_INFOWINDOW_ID"
  ADEMPIERE_AD_USERDEF_INFO }o--o| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_AD_USERDEF_INFO }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_USERDEF_INFO }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_USERDEF_INFO }o--o| ADEMPIERE_AD_WINDOW : "AD_WINDOW_ID"
  ADEMPIERE_AD_USERDEF_INFO }o--o| ADEMPIERE_AD_WINDOW : "PO_WINDOW_ID"
  ADEMPIERE_AD_INFOWINDOW }o--o| ADEMPIERE_AD_WINDOW : "AD_WINDOW_ID"
  ADEMPIERE_AD_INFOWINDOW }o--o| ADEMPIERE_AD_WINDOW : "PO_WINDOW_ID"
  ADEMPIERE_AD_ROLE }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_AD_USERDEF_INFO_COLUMN }o--|| ADEMPIERE_AD_USERDEF_INFO : "AD_USERDEF_INFO_ID"
  ADEMPIERE_AD_USERDEF_INFO_RELATED }o--|| ADEMPIERE_AD_USERDEF_INFO : "AD_USERDEF_INFO_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_USERDEF_INFO` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_USERDEF_INFO](../../target/silver/tables/adempiere__ad_userdef_info.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_USERDEF_INFO_ID` | `ADEMPIERE__AD_USERDEF_INFO.AD_USERDEF_INFO_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_USERDEF_INFO.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_USERDEF_INFO.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_USERDEF_INFO.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_USERDEF_INFO.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_USERDEF_INFO.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_USERDEF_INFO.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_USERDEF_INFO.UPDATEDBY` |  |  |
| `AD_ROLE_ID` | `ADEMPIERE__AD_USERDEF_INFO.AD_ROLE_ID` |  |  |
| `AD_USER_ID` | `ADEMPIERE__AD_USERDEF_INFO.AD_USER_ID` |  |  |
| `AD_INFOWINDOW_ID` | `ADEMPIERE__AD_USERDEF_INFO.AD_INFOWINDOW_ID` |  |  |
| `NAME` | `ADEMPIERE__AD_USERDEF_INFO.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_USERDEF_INFO.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__AD_USERDEF_INFO.HELP` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__AD_USERDEF_INFO.AD_LANGUAGE` |  |  |
| `AD_USERDEF_INFO_UU` | `ADEMPIERE__AD_USERDEF_INFO.AD_USERDEF_INFO_UU` |  |  |
| `ISSHOWINDASHBOARD` | `ADEMPIERE__AD_USERDEF_INFO.ISSHOWINDASHBOARD` |  |  |
| `SEQNO` | `ADEMPIERE__AD_USERDEF_INFO.SEQNO` |  |  |
| `IMAGEURL` | `ADEMPIERE__AD_USERDEF_INFO.IMAGEURL` |  |  |
| `AD_WINDOW_ID` | `ADEMPIERE__AD_USERDEF_INFO.AD_WINDOW_ID` |  |  |
| `PO_WINDOW_ID` | `ADEMPIERE__AD_USERDEF_INFO.PO_WINDOW_ID` |  |  |
