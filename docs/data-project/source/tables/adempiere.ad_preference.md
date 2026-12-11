---
title: "ADEMPIERE.AD_PREFERENCE"
order: 200
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.8c1f21
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_PREFERENCE

<!-- ekos:manual id="source-adempiere.ad_preference" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_PREFERENCE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `AD_WINDOW_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_WINDOW.AD_WINDOW_ID](../../source/tables/adempiere.ad_window.md) |  |  |  |
| 10 | `AD_USER_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 11 | `ATTRIBUTE` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `VALUE` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 13 | `AD_PREFERENCE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 14 | `AD_PROCESS_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_PROCESS.AD_PROCESS_ID](../../source/tables/adempiere.ad_process.md) |  |  |  |
| 15 | `PREFERENCEFOR` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `AD_INFOWINDOW_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_INFOWINDOW.AD_INFOWINDOW_ID](../../source/tables/adempiere.ad_infowindow.md) |  |  |  |
| 17 | `AD_FORM_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_FORM.AD_FORM_ID](../../source/tables/adempiere.ad_form.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_FORM](../../source/tables/adempiere.ad_form.md) | AD_FORM_ID → AD_FORM_ID | ADFORM_ADPREFERENCE |
| → references | [ADEMPIERE.AD_INFOWINDOW](../../source/tables/adempiere.ad_infowindow.md) | AD_INFOWINDOW_ID → AD_INFOWINDOW_ID | AD_INFOWINDOW_PREFERENCE |
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | AD_PREFERENCE_CLIENT |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | AD_PREFERENCE_ORG |
| → references | [ADEMPIERE.AD_PROCESS](../../source/tables/adempiere.ad_process.md) | AD_PROCESS_ID → AD_PROCESS_ID | AD_PROCESS_PREFERENCE |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | AD_USER_PREFERENCE |
| → references | [ADEMPIERE.AD_WINDOW](../../source/tables/adempiere.ad_window.md) | AD_WINDOW_ID → AD_WINDOW_ID | AD_WINDOW_PREFERENCE |

```mermaid
erDiagram
  ADEMPIERE_AD_PREFERENCE {
    NUMBER AD_PREFERENCE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_USER_ID FK
    VARCHAR2 ATTRIBUTE
    VARCHAR2 VALUE
    VARCHAR2 AD_PREFERENCE_UU
    NUMBER AD_PROCESS_ID FK
    CHAR PREFERENCEFOR
    NUMBER AD_INFOWINDOW_ID FK
    NUMBER AD_FORM_ID FK
  }
  ADEMPIERE_AD_FORM {
    NUMBER AD_FORM_ID PK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_CTXHELP_ID FK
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
  ADEMPIERE_AD_PROCESS {
    NUMBER AD_PROCESS_ID PK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_REPORTVIEW_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER AD_FORM_ID FK
    NUMBER AD_CTXHELP_ID FK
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
  ADEMPIERE_AD_PREFERENCE }o--o| ADEMPIERE_AD_FORM : "AD_FORM_ID"
  ADEMPIERE_AD_PREFERENCE }o--o| ADEMPIERE_AD_INFOWINDOW : "AD_INFOWINDOW_ID"
  ADEMPIERE_AD_PREFERENCE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_PREFERENCE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_PREFERENCE }o--o| ADEMPIERE_AD_PROCESS : "AD_PROCESS_ID"
  ADEMPIERE_AD_PREFERENCE }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_PREFERENCE }o--o| ADEMPIERE_AD_WINDOW : "AD_WINDOW_ID"
  ADEMPIERE_AD_INFOWINDOW }o--o| ADEMPIERE_AD_PROCESS : "AD_PROCESS_ID"
  ADEMPIERE_AD_INFOWINDOW }o--o| ADEMPIERE_AD_WINDOW : "AD_WINDOW_ID"
  ADEMPIERE_AD_INFOWINDOW }o--o| ADEMPIERE_AD_WINDOW : "PO_WINDOW_ID"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_PROCESS }o--o| ADEMPIERE_AD_FORM : "AD_FORM_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_AD_WINDOW }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_WINDOW }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_PREFERENCE` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 17 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__AD_PREFERENCE](../../target/silver/tables/adempiere__ad_preference.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_PREFERENCE_ID` | `ADEMPIERE__AD_PREFERENCE.AD_PREFERENCE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_PREFERENCE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_PREFERENCE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_PREFERENCE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_PREFERENCE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_PREFERENCE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_PREFERENCE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_PREFERENCE.UPDATEDBY` |  |  |
| `AD_WINDOW_ID` | `ADEMPIERE__AD_PREFERENCE.AD_WINDOW_ID` |  |  |
| `AD_USER_ID` | `ADEMPIERE__AD_PREFERENCE.AD_USER_ID` |  |  |
| `ATTRIBUTE` | `ADEMPIERE__AD_PREFERENCE.ATTRIBUTE` |  |  |
| `VALUE` | `ADEMPIERE__AD_PREFERENCE.VALUE` |  |  |
| `AD_PREFERENCE_UU` | `ADEMPIERE__AD_PREFERENCE.AD_PREFERENCE_UU` |  |  |
| `AD_PROCESS_ID` | `ADEMPIERE__AD_PREFERENCE.AD_PROCESS_ID` |  |  |
| `PREFERENCEFOR` | `ADEMPIERE__AD_PREFERENCE.PREFERENCEFOR` |  |  |
| `AD_INFOWINDOW_ID` | `ADEMPIERE__AD_PREFERENCE.AD_INFOWINDOW_ID` |  |  |
| `AD_FORM_ID` | `ADEMPIERE__AD_PREFERENCE.AD_FORM_ID` |  |  |
