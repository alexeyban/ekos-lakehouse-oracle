---
title: "ADEMPIERE.PA_GOAL"
order: 839
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.f5fa75
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PA_GOAL

<!-- ekos:manual id="source-adempiere.pa_goal" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `PA_GOAL_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `SEQNO` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 12 | `NOTE` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 13 | `AD_USER_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 14 | `PA_COLORSCHEMA_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.PA_COLORSCHEMA.PA_COLORSCHEMA_ID](../../source/tables/adempiere.pa_colorschema.md) |  |  |  |
| 15 | `ISSUMMARY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `PA_GOALPARENT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.PA_GOAL.PA_GOAL_ID](../../source/tables/adempiere.pa_goal.md) |  |  |  |
| 17 | `PA_MEASURE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.PA_MEASURE.PA_MEASURE_ID](../../source/tables/adempiere.pa_measure.md) |  |  |  |
| 18 | `RELATIVEWEIGHT` | `NUMBER` | null |  |  |  |  |  |  |
| 19 | `MEASURETARGET` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 20 | `MEASURESCOPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 21 | `MEASUREDISPLAY` | `CHAR(1)` | null |  |  |  |  |  |  |
| 22 | `DATEFROM` | `DATE` | null |  |  |  |  |  |  |
| 23 | `DATETO` | `DATE` | null |  |  |  |  |  |  |
| 24 | `MEASUREACTUAL` | `NUMBER` | null | yes |  |  |  |  |  |
| 25 | `GOALPERFORMANCE` | `NUMBER` | null |  |  |  |  |  |  |
| 26 | `DATELASTRUN` | `DATE` | null |  |  |  |  |  |  |
| 27 | `AD_ROLE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_ROLE.AD_ROLE_ID](../../source/tables/adempiere.ad_role.md) |  |  |  |
| 28 | `CHARTTYPE` | `VARCHAR2(2 CHAR)` | NOT NULL | yes |  |  |  |  |  |
| 29 | `PA_GOAL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_ROLE](../../source/tables/adempiere.ad_role.md) | AD_ROLE_ID → AD_ROLE_ID | ADROLE_PAGOAL |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_PAGOAL |
| → references | [ADEMPIERE.PA_COLORSCHEMA](../../source/tables/adempiere.pa_colorschema.md) | PA_COLORSCHEMA_ID → PA_COLORSCHEMA_ID | PACOLORSCHEMA_PAGOAL |
| → references | [ADEMPIERE.PA_GOAL](../../source/tables/adempiere.pa_goal.md) | PA_GOALPARENT_ID → PA_GOAL_ID | PAGOALPARENT_PAGOAL |
| → references | [ADEMPIERE.PA_MEASURE](../../source/tables/adempiere.pa_measure.md) | PA_MEASURE_ID → PA_MEASURE_ID | PAMEASURE_PAGOAL |
| ← referenced by | [ADEMPIERE.PA_DASHBOARDCONTENT](../../source/tables/adempiere.pa_dashboardcontent.md) | PA_GOAL_ID → PA_GOAL_ID | PAGOAL_PADASHBOARDCONTENT |
| ← referenced by | [ADEMPIERE.PA_GOAL](../../source/tables/adempiere.pa_goal.md) | PA_GOALPARENT_ID → PA_GOAL_ID | PAGOALPARENT_PAGOAL |
| ← referenced by | [ADEMPIERE.PA_GOALRESTRICTION](../../source/tables/adempiere.pa_goalrestriction.md) | PA_GOAL_ID → PA_GOAL_ID | PAGOAL_PAGOALRESTRICTION |

```mermaid
erDiagram
  ADEMPIERE_PA_GOAL {
    NUMBER PA_GOAL_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER SEQNO
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 NOTE
    NUMBER AD_USER_ID FK
    NUMBER PA_COLORSCHEMA_ID FK
    CHAR ISSUMMARY
    NUMBER PA_GOALPARENT_ID FK
    NUMBER PA_MEASURE_ID FK
    NUMBER RELATIVEWEIGHT
    NUMBER MEASURETARGET
    CHAR MEASURESCOPE
    CHAR MEASUREDISPLAY
    DATE DATEFROM
    DATE DATETO
    NUMBER MEASUREACTUAL
    NUMBER GOALPERFORMANCE
    DATE DATELASTRUN
    NUMBER AD_ROLE_ID FK
    VARCHAR2 CHARTTYPE
    VARCHAR2 PA_GOAL_UU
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
  ADEMPIERE_PA_COLORSCHEMA {
    NUMBER PA_COLORSCHEMA_ID PK
    NUMBER AD_PRINTCOLOR1_ID FK
    NUMBER AD_PRINTCOLOR2_ID FK
    NUMBER AD_PRINTCOLOR3_ID FK
    NUMBER AD_PRINTCOLOR4_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_PA_MEASURE {
    NUMBER PA_MEASURE_ID PK
    NUMBER PA_MEASURECALC_ID FK
    NUMBER PA_BENCHMARK_ID FK
    NUMBER PA_RATIO_ID FK
    NUMBER PA_HIERARCHY_ID FK
    NUMBER R_REQUESTTYPE_ID FK
    NUMBER C_PROJECTTYPE_ID FK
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
  ADEMPIERE_PA_GOALRESTRICTION {
    NUMBER PA_GOALRESTRICTION_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER PA_GOAL_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER ORG_ID FK
    NUMBER C_BP_GROUP_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
  }
  ADEMPIERE_PA_GOAL }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_PA_GOAL }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_PA_GOAL }o--|| ADEMPIERE_PA_COLORSCHEMA : "PA_COLORSCHEMA_ID"
  ADEMPIERE_PA_GOAL }o--o| ADEMPIERE_PA_GOAL : "PA_GOALPARENT_ID"
  ADEMPIERE_PA_GOAL }o--o| ADEMPIERE_PA_MEASURE : "PA_MEASURE_ID"
  ADEMPIERE_AD_ROLE }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_PA_DASHBOARDCONTENT }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_PA_DASHBOARDCONTENT }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_PA_DASHBOARDCONTENT }o--o| ADEMPIERE_PA_GOAL : "PA_GOAL_ID"
  ADEMPIERE_PA_GOALRESTRICTION }o--|| ADEMPIERE_PA_GOAL : "PA_GOAL_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PA_GOAL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PA_GOAL](../../target/silver/tables/adempiere__pa_goal.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `PA_GOAL_ID` | `ADEMPIERE__PA_GOAL.PA_GOAL_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__PA_GOAL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PA_GOAL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__PA_GOAL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__PA_GOAL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PA_GOAL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__PA_GOAL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PA_GOAL.UPDATEDBY` |  |  |
| `SEQNO` | `ADEMPIERE__PA_GOAL.SEQNO` |  |  |
| `NAME` | `ADEMPIERE__PA_GOAL.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__PA_GOAL.DESCRIPTION` |  |  |
| `NOTE` | `ADEMPIERE__PA_GOAL.NOTE` |  |  |
| `AD_USER_ID` | `ADEMPIERE__PA_GOAL.AD_USER_ID` |  |  |
| `PA_COLORSCHEMA_ID` | `ADEMPIERE__PA_GOAL.PA_COLORSCHEMA_ID` |  |  |
| `ISSUMMARY` | `ADEMPIERE__PA_GOAL.ISSUMMARY` |  |  |
| `PA_GOALPARENT_ID` | `ADEMPIERE__PA_GOAL.PA_GOALPARENT_ID` |  |  |
| `PA_MEASURE_ID` | `ADEMPIERE__PA_GOAL.PA_MEASURE_ID` |  |  |
| `RELATIVEWEIGHT` | `ADEMPIERE__PA_GOAL.RELATIVEWEIGHT` |  |  |
| `MEASURETARGET` | `ADEMPIERE__PA_GOAL.MEASURETARGET` |  |  |
| `MEASURESCOPE` | `ADEMPIERE__PA_GOAL.MEASURESCOPE` |  |  |
| `MEASUREDISPLAY` | `ADEMPIERE__PA_GOAL.MEASUREDISPLAY` |  |  |
| `DATEFROM` | `ADEMPIERE__PA_GOAL.DATEFROM` |  |  |
| `DATETO` | `ADEMPIERE__PA_GOAL.DATETO` |  |  |
| `MEASUREACTUAL` | `ADEMPIERE__PA_GOAL.MEASUREACTUAL` |  |  |
| `GOALPERFORMANCE` | `ADEMPIERE__PA_GOAL.GOALPERFORMANCE` |  |  |
| `DATELASTRUN` | `ADEMPIERE__PA_GOAL.DATELASTRUN` |  |  |
| `AD_ROLE_ID` | `ADEMPIERE__PA_GOAL.AD_ROLE_ID` |  |  |
| `CHARTTYPE` | `ADEMPIERE__PA_GOAL.CHARTTYPE` |  |  |
| `PA_GOAL_UU` | `ADEMPIERE__PA_GOAL.PA_GOAL_UU` |  |  |
