---
title: "ADEMPIERE.PA_DASHBOARDPREFERENCE"
order: 835
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.d01d19
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PA_DASHBOARDPREFERENCE

<!-- ekos:manual id="source-adempiere.pa_dashboardpreference" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ROLE_ID` | `NUMBER(10,0)` | NOT NULL | yes |  | [ADEMPIERE.AD_ROLE.AD_ROLE_ID](../../source/tables/adempiere.ad_role.md) |  |  |  |
| 4 | `AD_USER_ID` | `NUMBER(10,0)` | NOT NULL | yes |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 5 | `COLUMNNO` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 9 | `ISCOLLAPSEDBYDEFAULT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 10 | `ISSHOWINDASHBOARD` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `LINE` | `NUMBER` | null | yes |  |  |  |  |  |
| 12 | `PA_DASHBOARDCONTENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.PA_DASHBOARDCONTENT.PA_DASHBOARDCONTENT_ID](../../source/tables/adempiere.pa_dashboardcontent.md) |  |  |  |
| 13 | `PA_DASHBOARDPREFERENCE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 14 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 15 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 16 | `PA_DASHBOARDPREFERENCE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 17 | `FLEXGROW` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_ROLE](../../source/tables/adempiere.ad_role.md) | AD_ROLE_ID → AD_ROLE_ID | ADROLE_PADASHBOARDPREFERENCE |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_PADASHBOARDPREFERENCE |
| → references | [ADEMPIERE.PA_DASHBOARDCONTENT](../../source/tables/adempiere.pa_dashboardcontent.md) | PA_DASHBOARDCONTENT_ID → PA_DASHBOARDCONTENT_ID | PADASHBOARDCONTENT_PADASHPREF |

```mermaid
erDiagram
  ADEMPIERE_PA_DASHBOARDPREFERENCE {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_ROLE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER COLUMNNO
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    CHAR ISCOLLAPSEDBYDEFAULT
    CHAR ISSHOWINDASHBOARD
    NUMBER LINE
    NUMBER PA_DASHBOARDCONTENT_ID FK
    NUMBER PA_DASHBOARDPREFERENCE_ID PK
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 PA_DASHBOARDPREFERENCE_UU
    NUMBER FLEXGROW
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
  ADEMPIERE_PA_DASHBOARDPREFERENCE }o--|| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_PA_DASHBOARDPREFERENCE }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_PA_DASHBOARDPREFERENCE }o--|| ADEMPIERE_PA_DASHBOARDCONTENT : "PA_DASHBOARDCONTENT_ID"
  ADEMPIERE_AD_ROLE }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_PA_DASHBOARDCONTENT }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_PA_DASHBOARDCONTENT }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PA_DASHBOARDPREFERENCE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_app, deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PA_DASHBOARDPREFERENCE](../../target/silver/tables/adempiere__pa_dashboardpreference.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__PA_DASHBOARDPREFERENCE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PA_DASHBOARDPREFERENCE.AD_ORG_ID` |  |  |
| `AD_ROLE_ID` | `ADEMPIERE__PA_DASHBOARDPREFERENCE.AD_ROLE_ID` |  |  |
| `AD_USER_ID` | `ADEMPIERE__PA_DASHBOARDPREFERENCE.AD_USER_ID` |  |  |
| `COLUMNNO` | `ADEMPIERE__PA_DASHBOARDPREFERENCE.COLUMNNO` |  |  |
| `CREATED` | `ADEMPIERE__PA_DASHBOARDPREFERENCE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PA_DASHBOARDPREFERENCE.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__PA_DASHBOARDPREFERENCE.ISACTIVE` |  |  |
| `ISCOLLAPSEDBYDEFAULT` | `ADEMPIERE__PA_DASHBOARDPREFERENCE.ISCOLLAPSEDBYDEFAULT` |  |  |
| `ISSHOWINDASHBOARD` | `ADEMPIERE__PA_DASHBOARDPREFERENCE.ISSHOWINDASHBOARD` |  |  |
| `LINE` | `ADEMPIERE__PA_DASHBOARDPREFERENCE.LINE` |  |  |
| `PA_DASHBOARDCONTENT_ID` | `ADEMPIERE__PA_DASHBOARDPREFERENCE.PA_DASHBOARDCONTENT_ID` |  |  |
| `PA_DASHBOARDPREFERENCE_ID` | `ADEMPIERE__PA_DASHBOARDPREFERENCE.PA_DASHBOARDPREFERENCE_ID` |  |  |
| `UPDATED` | `ADEMPIERE__PA_DASHBOARDPREFERENCE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PA_DASHBOARDPREFERENCE.UPDATEDBY` |  |  |
| `PA_DASHBOARDPREFERENCE_UU` | `ADEMPIERE__PA_DASHBOARDPREFERENCE.PA_DASHBOARDPREFERENCE_UU` |  |  |
| `FLEXGROW` | `ADEMPIERE__PA_DASHBOARDPREFERENCE.FLEXGROW` |  |  |
