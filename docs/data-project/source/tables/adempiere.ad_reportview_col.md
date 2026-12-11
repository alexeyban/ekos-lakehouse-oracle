---
title: "ADEMPIERE.AD_REPORTVIEW_COL"
order: 240
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6d29c9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_REPORTVIEW_COL

<!-- ekos:manual id="source-adempiere.ad_reportview_col" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_REPORTVIEW_COL_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `AD_REPORTVIEW_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_REPORTVIEW.AD_REPORTVIEW_ID](../../source/tables/adempiere.ad_reportview.md) |  |  |  |
| 10 | `AD_COLUMN_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_COLUMN.AD_COLUMN_ID](../../source/tables/adempiere.ad_column.md) |  |  |  |
| 11 | `FUNCTIONCOLUMN` | `VARCHAR2(124 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `ISGROUPFUNCTION` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `AD_REPORTVIEW_COL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_COLUMN](../../source/tables/adempiere.ad_column.md) | AD_COLUMN_ID → AD_COLUMN_ID | ADCOLUMN_ADREPORTVIEWCOL |
| → references | [ADEMPIERE.AD_REPORTVIEW](../../source/tables/adempiere.ad_reportview.md) | AD_REPORTVIEW_ID → AD_REPORTVIEW_ID | ADREPORTVIEW_COL |

```mermaid
erDiagram
  ADEMPIERE_AD_REPORTVIEW_COL {
    NUMBER AD_REPORTVIEW_COL_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_REPORTVIEW_ID FK
    NUMBER AD_COLUMN_ID FK
    VARCHAR2 FUNCTIONCOLUMN
    CHAR ISGROUPFUNCTION
    VARCHAR2 AD_REPORTVIEW_COL_UU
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
  ADEMPIERE_AD_REPORTVIEW {
    NUMBER AD_REPORTVIEW_ID PK
    NUMBER AD_TABLE_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_REPORTVIEW_COL }o--o| ADEMPIERE_AD_COLUMN : "AD_COLUMN_ID"
  ADEMPIERE_AD_REPORTVIEW_COL }o--|| ADEMPIERE_AD_REPORTVIEW : "AD_REPORTVIEW_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_REPORTVIEW_COL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_REPORTVIEW_COL](../../target/silver/tables/adempiere__ad_reportview_col.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_REPORTVIEW_COL_ID` | `ADEMPIERE__AD_REPORTVIEW_COL.AD_REPORTVIEW_COL_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_REPORTVIEW_COL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_REPORTVIEW_COL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_REPORTVIEW_COL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_REPORTVIEW_COL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_REPORTVIEW_COL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_REPORTVIEW_COL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_REPORTVIEW_COL.UPDATEDBY` |  |  |
| `AD_REPORTVIEW_ID` | `ADEMPIERE__AD_REPORTVIEW_COL.AD_REPORTVIEW_ID` |  |  |
| `AD_COLUMN_ID` | `ADEMPIERE__AD_REPORTVIEW_COL.AD_COLUMN_ID` |  |  |
| `FUNCTIONCOLUMN` | `ADEMPIERE__AD_REPORTVIEW_COL.FUNCTIONCOLUMN` |  |  |
| `ISGROUPFUNCTION` | `ADEMPIERE__AD_REPORTVIEW_COL.ISGROUPFUNCTION` |  |  |
| `AD_REPORTVIEW_COL_UU` | `ADEMPIERE__AD_REPORTVIEW_COL.AD_REPORTVIEW_COL_UU` |  |  |
