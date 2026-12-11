---
title: "ADEMPIERE.AD_STATUSLINE"
order: 256
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.044c6f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_STATUSLINE

<!-- ekos:manual id="source-adempiere.ad_statusline" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_STATUSLINE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 4 | `AD_STATUSLINE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 7 | `ENTITYTYPE` | `VARCHAR2(40 CHAR)` | NOT NULL | yes |  | [ADEMPIERE.AD_ENTITYTYPE.ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `UPDATED` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 11 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 12 | `AD_MESSAGE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_MESSAGE.AD_MESSAGE_ID](../../source/tables/adempiere.ad_message.md) |  |  |  |
| 13 | `SQLSTATEMENT` | `VARCHAR2(2000 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 14 | `AD_STYLE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_STYLE.AD_STYLE_ID](../../source/tables/adempiere.ad_style.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_ADSTATUSLINE |
| → references | [ADEMPIERE.AD_MESSAGE](../../source/tables/adempiere.ad_message.md) | AD_MESSAGE_ID → AD_MESSAGE_ID | ADMESSAGE_ADSTATUSLINE |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADSTATUSLINE |
| → references | [ADEMPIERE.AD_STYLE](../../source/tables/adempiere.ad_style.md) | AD_STYLE_ID → AD_STYLE_ID | ADSTYLE_ADSTATUSLINE |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | CREATEDBY → AD_USER_ID | CREATEDBY_ADSTATUSLINE |
| → references | [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) | ENTITYTYPE → ENTITYTYPE | ENTITYTYPE_ADSTATUSLINE |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_ADSTATUSLINE |
| ← referenced by | [ADEMPIERE.AD_STATUSLINEUSEDIN](../../source/tables/adempiere.ad_statuslineusedin.md) | AD_STATUSLINE_ID → AD_STATUSLINE_ID | ADSTATUSLINE_ADSTATUSLINEUSEDI |
| ← referenced by | [ADEMPIERE.PA_DASHBOARDCONTENT](../../source/tables/adempiere.pa_dashboardcontent.md) | AD_STATUSLINE_ID → AD_STATUSLINE_ID | ADSTATUSLINE_PADASHBOARDCONTEN |

```mermaid
erDiagram
  ADEMPIERE_AD_STATUSLINE {
    NUMBER AD_STATUSLINE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 AD_STATUSLINE_UU
    DATE CREATED
    NUMBER CREATEDBY FK
    VARCHAR2 ENTITYTYPE FK
    CHAR ISACTIVE
    VARCHAR2 NAME
    DATE UPDATED
    NUMBER UPDATEDBY FK
    NUMBER AD_MESSAGE_ID FK
    VARCHAR2 SQLSTATEMENT
    NUMBER AD_STYLE_ID FK
  }
  ADEMPIERE_AD_CLIENT {
    NUMBER AD_CLIENT_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_PASSWORDRULE_ID FK
  }
  ADEMPIERE_AD_MESSAGE {
    NUMBER AD_MESSAGE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_ORG {
    NUMBER AD_ORG_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
  }
  ADEMPIERE_AD_STYLE {
    NUMBER AD_STYLE_ID PK
    VARCHAR2 ENTITYTYPE FK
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
  ADEMPIERE_AD_ENTITYTYPE {
    VARCHAR2 ENTITYTYPE PK
  }
  ADEMPIERE_AD_STATUSLINEUSEDIN {
    NUMBER AD_STATUSLINEUSEDIN_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_STATUSLINE_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_TAB_ID FK
    NUMBER AD_TABLE_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_INFOWINDOW_ID FK
  }
  ADEMPIERE_PA_DASHBOARDCONTENT {
    NUMBER PA_DASHBOARDCONTENT_ID PK
    NUMBER AD_WINDOW_ID FK
    NUMBER PA_GOAL_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_ROLE_ID FK
    NUMBER AD_CHART_ID FK
    NUMBER AD_STATUSLINE_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
  }
  ADEMPIERE_AD_STATUSLINE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_STATUSLINE }o--|| ADEMPIERE_AD_MESSAGE : "AD_MESSAGE_ID"
  ADEMPIERE_AD_STATUSLINE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_STATUSLINE }o--o| ADEMPIERE_AD_STYLE : "AD_STYLE_ID"
  ADEMPIERE_AD_STATUSLINE }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_STATUSLINE }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_STATUSLINE }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_MESSAGE }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_MESSAGE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_MESSAGE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_STYLE }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_AD_STATUSLINEUSEDIN }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_STATUSLINEUSEDIN }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_STATUSLINEUSEDIN }o--|| ADEMPIERE_AD_STATUSLINE : "AD_STATUSLINE_ID"
  ADEMPIERE_AD_STATUSLINEUSEDIN }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_STATUSLINEUSEDIN }o--o| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_STATUSLINEUSEDIN }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_PA_DASHBOARDCONTENT }o--o| ADEMPIERE_AD_STATUSLINE : "AD_STATUSLINE_ID"
  ADEMPIERE_PA_DASHBOARDCONTENT }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_STATUSLINE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_STATUSLINE](../../target/silver/tables/adempiere__ad_statusline.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_STATUSLINE_ID` | `ADEMPIERE__AD_STATUSLINE.AD_STATUSLINE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_STATUSLINE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_STATUSLINE.AD_ORG_ID` |  |  |
| `AD_STATUSLINE_UU` | `ADEMPIERE__AD_STATUSLINE.AD_STATUSLINE_UU` |  |  |
| `CREATED` | `ADEMPIERE__AD_STATUSLINE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_STATUSLINE.CREATEDBY` |  |  |
| `ENTITYTYPE` | `ADEMPIERE__AD_STATUSLINE.ENTITYTYPE` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_STATUSLINE.ISACTIVE` |  |  |
| `NAME` | `ADEMPIERE__AD_STATUSLINE.NAME` |  |  |
| `UPDATED` | `ADEMPIERE__AD_STATUSLINE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_STATUSLINE.UPDATEDBY` |  |  |
| `AD_MESSAGE_ID` | `ADEMPIERE__AD_STATUSLINE.AD_MESSAGE_ID` |  |  |
| `SQLSTATEMENT` | `ADEMPIERE__AD_STATUSLINE.SQLSTATEMENT` |  |  |
| `AD_STYLE_ID` | `ADEMPIERE__AD_STATUSLINE.AD_STYLE_ID` |  |  |
