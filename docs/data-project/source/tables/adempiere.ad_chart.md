---
title: "ADEMPIERE.AD_CHART"
order: 115
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.94ace7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_CHART

<!-- ekos:manual id="source-adempiere.ad_chart" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CHART_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `CHARTTYPE` | `VARCHAR2(2 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 11 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `WINHEIGHT` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 13 | `ISDISPLAYLEGEND` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `CHARTORIENTATION` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `ISTIMESERIES` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `TIMEUNIT` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 17 | `TIMESCOPE` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 18 | `DOMAINLABEL` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 19 | `RANGELABEL` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 20 | `AD_CHART_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 21 | `ENTITYTYPE` | `VARCHAR2(40 CHAR)` | NOT NULL | yes |  | [ADEMPIERE.AD_ENTITYTYPE.ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) | ENTITYTYPE → ENTITYTYPE | ENTITYT_ADCHART |
| ← referenced by | [ADEMPIERE.AD_CHARTDATASOURCE](../../source/tables/adempiere.ad_chartdatasource.md) | AD_CHART_ID → AD_CHART_ID | ADCHART_ADCHARTDATASOURCE |
| ← referenced by | [ADEMPIERE.AD_CHART_TRL](../../source/tables/adempiere.ad_chart_trl.md) | AD_CHART_ID → AD_CHART_ID | ADCHART_ADCHARTTRL |
| ← referenced by | [ADEMPIERE.AD_COLUMN](../../source/tables/adempiere.ad_column.md) | AD_CHART_ID → AD_CHART_ID | ADCHART_ADCOLUMN |
| ← referenced by | [ADEMPIERE.AD_FIELD](../../source/tables/adempiere.ad_field.md) | AD_CHART_ID → AD_CHART_ID | ADCHART_ADFIELD |
| ← referenced by | [ADEMPIERE.AD_USERDEF_FIELD](../../source/tables/adempiere.ad_userdef_field.md) | AD_CHART_ID → AD_CHART_ID | ADCHART_ADUSERDEFFIELD |
| ← referenced by | [ADEMPIERE.PA_DASHBOARDCONTENT](../../source/tables/adempiere.pa_dashboardcontent.md) | AD_CHART_ID → AD_CHART_ID | ADCHART_PADASHBOARDCONTENT |

```mermaid
erDiagram
  ADEMPIERE_AD_CHART {
    NUMBER AD_CHART_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    VARCHAR2 CHARTTYPE
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    CHAR ISACTIVE
    VARCHAR2 NAME
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER WINHEIGHT
    CHAR ISDISPLAYLEGEND
    CHAR CHARTORIENTATION
    CHAR ISTIMESERIES
    CHAR TIMEUNIT
    NUMBER TIMESCOPE
    VARCHAR2 DOMAINLABEL
    VARCHAR2 RANGELABEL
    VARCHAR2 AD_CHART_UU
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_ENTITYTYPE {
    VARCHAR2 ENTITYTYPE PK
  }
  ADEMPIERE_AD_CHARTDATASOURCE {
    NUMBER AD_CHARTDATASOURCE_ID PK
    NUMBER AD_CHART_ID FK
    NUMBER AD_TABLE_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_CHART_TRL {
    NUMBER AD_CHART_ID PK,FK
    NUMBER AD_CLIENT_ID FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_AD_COLUMN {
    NUMBER AD_COLUMN_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER AD_ELEMENT_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_CHART_ID FK
    NUMBER PA_DASHBOARDCONTENT_ID FK
    NUMBER AD_VAL_RULE_LOOKUP_ID FK
    NUMBER AD_INFOWINDOW_ID FK
    NUMBER FKCONSTRAINTMSG_ID FK
  }
  ADEMPIERE_AD_FIELD {
    NUMBER AD_FIELD_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_TAB_ID FK
    NUMBER AD_COLUMN_ID FK
    NUMBER AD_FIELDGROUP_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER INCLUDED_TAB_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER AD_LABELSTYLE_ID FK
    NUMBER AD_FIELDSTYLE_ID FK
    NUMBER AD_VAL_RULE_LOOKUP_ID FK
    NUMBER AD_CHART_ID FK
  }
  ADEMPIERE_AD_USERDEF_FIELD {
    NUMBER AD_USERDEF_FIELD_ID PK
    NUMBER AD_USERDEF_TAB_ID FK
    NUMBER AD_FIELD_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER AD_LABELSTYLE_ID FK
    NUMBER AD_FIELDSTYLE_ID FK
    NUMBER PA_DASHBOARDCONTENT_ID FK
    NUMBER AD_VAL_RULE_LOOKUP_ID FK
    NUMBER AD_FIELDGROUP_ID FK
    NUMBER AD_CHART_ID FK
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
  ADEMPIERE_AD_CHART }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_CHARTDATASOURCE }o--|| ADEMPIERE_AD_CHART : "AD_CHART_ID"
  ADEMPIERE_AD_CHARTDATASOURCE }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_CHART_TRL }o--|| ADEMPIERE_AD_CHART : "AD_CHART_ID"
  ADEMPIERE_AD_COLUMN }o--o| ADEMPIERE_AD_CHART : "AD_CHART_ID"
  ADEMPIERE_AD_COLUMN }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_COLUMN }o--o| ADEMPIERE_PA_DASHBOARDCONTENT : "PA_DASHBOARDCONTENT_ID"
  ADEMPIERE_AD_FIELD }o--o| ADEMPIERE_AD_CHART : "AD_CHART_ID"
  ADEMPIERE_AD_FIELD }o--o| ADEMPIERE_AD_COLUMN : "AD_COLUMN_ID"
  ADEMPIERE_AD_FIELD }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_USERDEF_FIELD }o--o| ADEMPIERE_AD_CHART : "AD_CHART_ID"
  ADEMPIERE_AD_USERDEF_FIELD }o--|| ADEMPIERE_AD_FIELD : "AD_FIELD_ID"
  ADEMPIERE_AD_USERDEF_FIELD }o--o| ADEMPIERE_PA_DASHBOARDCONTENT : "PA_DASHBOARDCONTENT_ID"
  ADEMPIERE_PA_DASHBOARDCONTENT }o--o| ADEMPIERE_AD_CHART : "AD_CHART_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_CHART` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_CHART](../../target/silver/tables/adempiere__ad_chart.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CHART_ID` | `ADEMPIERE__AD_CHART.AD_CHART_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_CHART.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_CHART.AD_ORG_ID` |  |  |
| `CHARTTYPE` | `ADEMPIERE__AD_CHART.CHARTTYPE` |  |  |
| `CREATED` | `ADEMPIERE__AD_CHART.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_CHART.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_CHART.DESCRIPTION` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_CHART.ISACTIVE` |  |  |
| `NAME` | `ADEMPIERE__AD_CHART.NAME` |  |  |
| `UPDATED` | `ADEMPIERE__AD_CHART.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_CHART.UPDATEDBY` |  |  |
| `WINHEIGHT` | `ADEMPIERE__AD_CHART.WINHEIGHT` |  |  |
| `ISDISPLAYLEGEND` | `ADEMPIERE__AD_CHART.ISDISPLAYLEGEND` |  |  |
| `CHARTORIENTATION` | `ADEMPIERE__AD_CHART.CHARTORIENTATION` |  |  |
| `ISTIMESERIES` | `ADEMPIERE__AD_CHART.ISTIMESERIES` |  |  |
| `TIMEUNIT` | `ADEMPIERE__AD_CHART.TIMEUNIT` |  |  |
| `TIMESCOPE` | `ADEMPIERE__AD_CHART.TIMESCOPE` |  |  |
| `DOMAINLABEL` | `ADEMPIERE__AD_CHART.DOMAINLABEL` |  |  |
| `RANGELABEL` | `ADEMPIERE__AD_CHART.RANGELABEL` |  |  |
| `AD_CHART_UU` | `ADEMPIERE__AD_CHART.AD_CHART_UU` |  |  |
| `ENTITYTYPE` | `ADEMPIERE__AD_CHART.ENTITYTYPE` |  |  |
