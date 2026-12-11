---
title: "AD_CHARTDATASOURCE"
order: 23
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.256d04
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_CHARTDATASOURCE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_ChartDatasource`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_chartdatasource_id` | numeric(10,0) | PK | yes | Chart Datasource |  |  |  |
| `ad_chart_id` | numeric(10,0) |  | yes | Chart | [AD_CHART](../../../source/data-model/ad/ad_chart.md) |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_table_id` | numeric(10,0) |  |  | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `categorycolumn` | character varying(124) |  |  | Category Column |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `datecolumn` | character varying(124) |  |  | Date Column |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |
| `fromclause` | character varying(2000) |  | yes | Sql FROM |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `keycolumn` | character varying(124) |  |  | Key Column |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `valuecolumn` | character varying(124) |  | yes | Value Column |  |  |  |
| `whereclause` | character varying(2000) |  |  | Sql WHERE |  |  |  |
| `timeoffset` | numeric(10,0) |  |  | Time Offset |  |  |  |
| `seriescolumn` | character varying(124) |  |  | Series Column |  |  |  |
| `ad_chartdatasource_uu` | character varying(36) |  |  | AD_ChartDatasource_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_chartdatasource.ad_chartdatasource_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CHART](../../../source/data-model/ad/ad_chart.md) | ad_chartdatasource.ad_chart_id → ad_chart.ad_chart_id | NO ACTION |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_chartdatasource.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_chartdatasource.ad_table_id → ad_table.ad_table_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_CHARTDATASOURCE_TRL](../../../source/data-model/ad/ad_chartdatasource_trl.md) | ad_chartdatasource_trl.ad_chartdatasource_id → ad_chartdatasource.ad_chartdatasource_id | CASCADE |

```mermaid
erDiagram
  AD_CHART ||--o{ AD_CHARTDATASOURCE : ""
  AD_CHARTDATASOURCE ||--o{ AD_CHARTDATASOURCE_TRL : ""
  AD_ENTITYTYPE ||--o{ AD_CHARTDATASOURCE : ""
  AD_TABLE ||--o{ AD_CHARTDATASOURCE : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

91 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-04-03T12:26 | iD11 | `modify_column` | KeyColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | SeriesColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | CategoryColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | DateColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | KeyColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | CategoryColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | ValueColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | DateColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | ValueColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | SeriesColumn | IDEMPIERE-6064 |
| 2022-03-24T10:11 | i9 | `modify_column` | WhereClause | IDEMPIERE-5241 |
| 2022-03-24T10:11 | i9 | `modify_column` | WhereClause | IDEMPIERE-5241 |
| 2022-03-24T10:11 | i9 | `modify_column` | WhereClause | IDEMPIERE-5241 |
| 2022-03-24T10:11 | i9 | `modify_column` | WhereClause | IDEMPIERE-5241 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.ad_chartdatasource.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
