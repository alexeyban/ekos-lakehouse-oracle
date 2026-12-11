---
title: "ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS"
order: 833
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.4c7715
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS

<!-- ekos:manual id="source-adempiere.pa_dashboardcontent_access" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 3 | `AD_ROLE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_ROLE.AD_ROLE_ID](../../source/tables/adempiere.ad_role.md) |  |  |  |
| 4 | `AD_USER_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 7 | `ISACTIVE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 8 | `PA_DASHBOARDCONTENT_ACCESS_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 9 | `PA_DASHBOARDCONTENT_ACCESS_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 10 | `PA_DASHBOARDCONTENT_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.PA_DASHBOARDCONTENT.PA_DASHBOARDCONTENT_ID](../../source/tables/adempiere.pa_dashboardcontent.md) |  |  |  |
| 11 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 12 | `UPDATEDBY` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_PADASHBOARDCONTENTACC |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_PADASHBOARDCONTENTACCESS |
| → references | [ADEMPIERE.AD_ROLE](../../source/tables/adempiere.ad_role.md) | AD_ROLE_ID → AD_ROLE_ID | ADROLE_PADASHBOARDCONTENTACCES |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_PADASHBOARDCONTENTACCES |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | CREATEDBY → AD_USER_ID | CREATEDBY_PADASHBOARDCONTENTAC |
| → references | [ADEMPIERE.PA_DASHBOARDCONTENT](../../source/tables/adempiere.pa_dashboardcontent.md) | PA_DASHBOARDCONTENT_ID → PA_DASHBOARDCONTENT_ID | PADASHBOARDCONTACC_PADASHBOARD |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_PADASHBOARDCONTENTAC |

```mermaid
erDiagram
  ADEMPIERE_PA_DASHBOARDCONTENT_ACCESS {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_ROLE_ID FK
    NUMBER AD_USER_ID FK
    DATE CREATED
    NUMBER CREATEDBY FK
    CHAR ISACTIVE
    NUMBER PA_DASHBOARDCONTENT_ACCESS_ID PK
    VARCHAR2 PA_DASHBOARDCONTENT_ACCESS_UU
    NUMBER PA_DASHBOARDCONTENT_ID FK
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
  ADEMPIERE_PA_DASHBOARDCONTENT_ACCESS }o--o| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_PA_DASHBOARDCONTENT_ACCESS }o--o| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_PA_DASHBOARDCONTENT_ACCESS }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_PA_DASHBOARDCONTENT_ACCESS }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_PA_DASHBOARDCONTENT_ACCESS }o--o| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_PA_DASHBOARDCONTENT_ACCESS }o--o| ADEMPIERE_PA_DASHBOARDCONTENT : "PA_DASHBOARDCONTENT_ID"
  ADEMPIERE_PA_DASHBOARDCONTENT_ACCESS }o--o| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_ROLE }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_ROLE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_ROLE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_PA_DASHBOARDCONTENT }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_PA_DASHBOARDCONTENT }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PA_DASHBOARDCONTENT_ACCESS](../../target/silver/tables/adempiere__pa_dashboardcontent_access.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__PA_DASHBOARDCONTENT_ACCESS.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PA_DASHBOARDCONTENT_ACCESS.AD_ORG_ID` |  |  |
| `AD_ROLE_ID` | `ADEMPIERE__PA_DASHBOARDCONTENT_ACCESS.AD_ROLE_ID` |  |  |
| `AD_USER_ID` | `ADEMPIERE__PA_DASHBOARDCONTENT_ACCESS.AD_USER_ID` |  |  |
| `CREATED` | `ADEMPIERE__PA_DASHBOARDCONTENT_ACCESS.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PA_DASHBOARDCONTENT_ACCESS.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__PA_DASHBOARDCONTENT_ACCESS.ISACTIVE` |  |  |
| `PA_DASHBOARDCONTENT_ACCESS_ID` | `ADEMPIERE__PA_DASHBOARDCONTENT_ACCESS.PA_DASHBOARDCONTENT_ACCESS_ID` |  |  |
| `PA_DASHBOARDCONTENT_ACCESS_UU` | `ADEMPIERE__PA_DASHBOARDCONTENT_ACCESS.PA_DASHBOARDCONTENT_ACCESS_UU` |  |  |
| `PA_DASHBOARDCONTENT_ID` | `ADEMPIERE__PA_DASHBOARDCONTENT_ACCESS.PA_DASHBOARDCONTENT_ID` |  |  |
| `UPDATED` | `ADEMPIERE__PA_DASHBOARDCONTENT_ACCESS.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PA_DASHBOARDCONTENT_ACCESS.UPDATEDBY` |  |  |
