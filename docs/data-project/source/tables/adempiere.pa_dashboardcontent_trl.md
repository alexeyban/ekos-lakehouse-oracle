---
title: "ADEMPIERE.PA_DASHBOARDCONTENT_TRL"
order: 834
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.4e15fa
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PA_DASHBOARDCONTENT_TRL

<!-- ekos:manual id="source-adempiere.pa_dashboardcontent_trl" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_LANGUAGE` | `VARCHAR2(6 CHAR)` | NOT NULL |  | PK | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 7 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 8 | `ISTRANSLATED` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(120 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `PA_DASHBOARDCONTENT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.PA_DASHBOARDCONTENT.PA_DASHBOARDCONTENT_ID](../../source/tables/adempiere.pa_dashboardcontent.md) |  |  |  |
| 11 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 12 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `PA_DASHBOARDCONTENT_TRL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 14 | `HTML` | `CLOB` | null | yes |  |  |  |  |  |
| 15 | `HELP` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGU_PADASHBOARDCONTENTTRL |
| → references | [ADEMPIERE.PA_DASHBOARDCONTENT](../../source/tables/adempiere.pa_dashboardcontent.md) | PA_DASHBOARDCONTENT_ID → PA_DASHBOARDCONTENT_ID | PADASHBOARDCONTENT_PADASHBOARD |

```mermaid
erDiagram
  ADEMPIERE_PA_DASHBOARDCONTENT_TRL {
    NUMBER AD_CLIENT_ID
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    CHAR ISACTIVE
    CHAR ISTRANSLATED
    VARCHAR2 NAME
    NUMBER PA_DASHBOARDCONTENT_ID PK,FK
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 PA_DASHBOARDCONTENT_TRL_UU
    CLOB HTML
    VARCHAR2 HELP
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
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
  ADEMPIERE_PA_DASHBOARDCONTENT_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_PA_DASHBOARDCONTENT_TRL }o--|| ADEMPIERE_PA_DASHBOARDCONTENT : "PA_DASHBOARDCONTENT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PA_DASHBOARDCONTENT_TRL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PA_DASHBOARDCONTENT_TRL](../../target/silver/tables/adempiere__pa_dashboardcontent_trl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__PA_DASHBOARDCONTENT_TRL.AD_CLIENT_ID` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__PA_DASHBOARDCONTENT_TRL.AD_LANGUAGE` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PA_DASHBOARDCONTENT_TRL.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__PA_DASHBOARDCONTENT_TRL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PA_DASHBOARDCONTENT_TRL.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__PA_DASHBOARDCONTENT_TRL.DESCRIPTION` |  |  |
| `ISACTIVE` | `ADEMPIERE__PA_DASHBOARDCONTENT_TRL.ISACTIVE` |  |  |
| `ISTRANSLATED` | `ADEMPIERE__PA_DASHBOARDCONTENT_TRL.ISTRANSLATED` |  |  |
| `NAME` | `ADEMPIERE__PA_DASHBOARDCONTENT_TRL.NAME` |  |  |
| `PA_DASHBOARDCONTENT_ID` | `ADEMPIERE__PA_DASHBOARDCONTENT_TRL.PA_DASHBOARDCONTENT_ID` |  |  |
| `UPDATED` | `ADEMPIERE__PA_DASHBOARDCONTENT_TRL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PA_DASHBOARDCONTENT_TRL.UPDATEDBY` |  |  |
| `PA_DASHBOARDCONTENT_TRL_UU` | `ADEMPIERE__PA_DASHBOARDCONTENT_TRL.PA_DASHBOARDCONTENT_TRL_UU` |  |  |
| `HTML` | `ADEMPIERE__PA_DASHBOARDCONTENT_TRL.HTML` |  |  |
| `HELP` | `ADEMPIERE__PA_DASHBOARDCONTENT_TRL.HELP` |  |  |
