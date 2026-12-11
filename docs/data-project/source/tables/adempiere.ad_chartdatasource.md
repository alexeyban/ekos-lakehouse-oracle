---
title: "ADEMPIERE.AD_CHARTDATASOURCE"
order: 116
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.49bd35
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_CHARTDATASOURCE

<!-- ekos:manual id="source-adempiere.ad_chartdatasource" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CHARTDATASOURCE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CHART_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CHART.AD_CHART_ID](../../source/tables/adempiere.ad_chart.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `AD_TABLE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 6 | `CATEGORYCOLUMN` | `VARCHAR2(124 CHAR)` | null | yes |  |  |  |  |  |
| 7 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `DATECOLUMN` | `VARCHAR2(124 CHAR)` | null | yes |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 11 | `ENTITYTYPE` | `VARCHAR2(40 CHAR)` | NOT NULL | yes |  | [ADEMPIERE.AD_ENTITYTYPE.ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) |  |  |  |
| 12 | `FROMCLAUSE` | `VARCHAR2(2000 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 13 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `KEYCOLUMN` | `VARCHAR2(124 CHAR)` | null | yes |  |  |  |  |  |
| 15 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 16 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 17 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 18 | `VALUECOLUMN` | `VARCHAR2(124 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 19 | `WHERECLAUSE` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 20 | `TIMEOFFSET` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 21 | `SERIESCOLUMN` | `VARCHAR2(124 CHAR)` | null | yes |  |  |  |  |  |
| 22 | `AD_CHARTDATASOURCE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CHART](../../source/tables/adempiere.ad_chart.md) | AD_CHART_ID → AD_CHART_ID | ADCHART_ADCHARTDATASOURCE |
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_ADCHARTDATASOURCE |
| → references | [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) | ENTITYTYPE → ENTITYTYPE | ENTITYT_ADCHARTDATASOURCE |
| ← referenced by | [ADEMPIERE.AD_CHARTDATASOURCE_TRL](../../source/tables/adempiere.ad_chartdatasource_trl.md) | AD_CHARTDATASOURCE_ID → AD_CHARTDATASOURCE_ID | ADCHARTDATASOURCEADCHARTDATAS |

```mermaid
erDiagram
  ADEMPIERE_AD_CHARTDATASOURCE {
    NUMBER AD_CHARTDATASOURCE_ID PK
    NUMBER AD_CHART_ID FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_TABLE_ID FK
    VARCHAR2 CATEGORYCOLUMN
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DATECOLUMN
    VARCHAR2 DESCRIPTION
    VARCHAR2 ENTITYTYPE FK
    VARCHAR2 FROMCLAUSE
    CHAR ISACTIVE
    VARCHAR2 KEYCOLUMN
    VARCHAR2 NAME
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 VALUECOLUMN
    VARCHAR2 WHERECLAUSE
    NUMBER TIMEOFFSET
    VARCHAR2 SERIESCOLUMN
    VARCHAR2 AD_CHARTDATASOURCE_UU
  }
  ADEMPIERE_AD_CHART {
    NUMBER AD_CHART_ID PK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_TABLE {
    NUMBER AD_TABLE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER PO_WINDOW_ID FK
  }
  ADEMPIERE_AD_ENTITYTYPE {
    VARCHAR2 ENTITYTYPE PK
  }
  ADEMPIERE_AD_CHARTDATASOURCE_TRL {
    NUMBER AD_CHARTDATASOURCE_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
  }
  ADEMPIERE_AD_CHARTDATASOURCE }o--|| ADEMPIERE_AD_CHART : "AD_CHART_ID"
  ADEMPIERE_AD_CHARTDATASOURCE }o--o| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_CHARTDATASOURCE }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_CHART }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_TABLE }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_CHARTDATASOURCE_TRL }o--|| ADEMPIERE_AD_CHARTDATASOURCE : "AD_CHARTDATASOURCE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_CHARTDATASOURCE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_CHARTDATASOURCE](../../target/silver/tables/adempiere__ad_chartdatasource.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CHARTDATASOURCE_ID` | `ADEMPIERE__AD_CHARTDATASOURCE.AD_CHARTDATASOURCE_ID` |  |  |
| `AD_CHART_ID` | `ADEMPIERE__AD_CHARTDATASOURCE.AD_CHART_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_CHARTDATASOURCE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_CHARTDATASOURCE.AD_ORG_ID` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_CHARTDATASOURCE.AD_TABLE_ID` |  |  |
| `CATEGORYCOLUMN` | `ADEMPIERE__AD_CHARTDATASOURCE.CATEGORYCOLUMN` |  |  |
| `CREATED` | `ADEMPIERE__AD_CHARTDATASOURCE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_CHARTDATASOURCE.CREATEDBY` |  |  |
| `DATECOLUMN` | `ADEMPIERE__AD_CHARTDATASOURCE.DATECOLUMN` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_CHARTDATASOURCE.DESCRIPTION` |  |  |
| `ENTITYTYPE` | `ADEMPIERE__AD_CHARTDATASOURCE.ENTITYTYPE` |  |  |
| `FROMCLAUSE` | `ADEMPIERE__AD_CHARTDATASOURCE.FROMCLAUSE` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_CHARTDATASOURCE.ISACTIVE` |  |  |
| `KEYCOLUMN` | `ADEMPIERE__AD_CHARTDATASOURCE.KEYCOLUMN` |  |  |
| `NAME` | `ADEMPIERE__AD_CHARTDATASOURCE.NAME` |  |  |
| `UPDATED` | `ADEMPIERE__AD_CHARTDATASOURCE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_CHARTDATASOURCE.UPDATEDBY` |  |  |
| `VALUECOLUMN` | `ADEMPIERE__AD_CHARTDATASOURCE.VALUECOLUMN` |  |  |
| `WHERECLAUSE` | `ADEMPIERE__AD_CHARTDATASOURCE.WHERECLAUSE` |  |  |
| `TIMEOFFSET` | `ADEMPIERE__AD_CHARTDATASOURCE.TIMEOFFSET` |  |  |
| `SERIESCOLUMN` | `ADEMPIERE__AD_CHARTDATASOURCE.SERIESCOLUMN` |  |  |
| `AD_CHARTDATASOURCE_UU` | `ADEMPIERE__AD_CHARTDATASOURCE.AD_CHARTDATASOURCE_UU` |  |  |
