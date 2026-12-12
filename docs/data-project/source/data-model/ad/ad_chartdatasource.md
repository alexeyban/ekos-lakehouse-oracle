---
title: "AD_CHARTDATASOURCE"
order: 23
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.0ba5bd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_CHARTDATASOURCE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_ChartDatasource`, access level 6 - System - Client.

## Columns

22 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_chartdatasource_id` | Chart Datasource | numeric(10,0) | PK | yes | Chart Datasource |
| `ad_chart_id` | Chart | numeric(10,0) | → [AD_CHART](../../../source/data-model/ad/ad_chart.md) | yes | Chart |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  | Database Table information |
| `categorycolumn` | Category Column | character varying(124) |  |  | Fully qualified data category column |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `datecolumn` | Date Column | character varying(124) |  |  | Fully qualified date column |
| `description` | Description | character varying(255) |  |  | Optional short description of the record; default `NULL::character varying` |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes | Dictionary Entity Type; Determines ownership and synchronization; default `'U'::character varying` |
| `fromclause` | Sql FROM | character varying(2000) |  | yes | SQL FROM clause |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `keycolumn` | Key Column | character varying(124) |  |  | Key Column for Table |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `valuecolumn` | Value Column | character varying(124) |  | yes | Fully qualified data value column |
| `whereclause` | Sql WHERE | character varying(2000) |  |  | Fully qualified SQL WHERE clause |
| `timeoffset` | Time Offset | numeric(10,0) |  |  | Number of time units to offset displayed chart data from the current date. |
| `seriescolumn` | Series Column | character varying(124) |  |  | Series Column |
| `ad_chartdatasource_uu` | AD_ChartDatasource_UU | character varying(36) |  |  | AD_ChartDatasource_UU; default `NULL::character varying` |

values is given for 1 of 22 rows only: `isactive` (`Y` yes, `N` no).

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

operation: `modify_column` (all 15 rows).

| applied | release | column | tickets |
|---|---|---|---|
| 2024-04-03T12:26 | iD11 | KeyColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | SeriesColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | CategoryColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | DateColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | KeyColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | CategoryColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | ValueColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | DateColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | ValueColumn | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | SeriesColumn | IDEMPIERE-6064 |
| 2022-03-24T10:11 | i9 | WhereClause | IDEMPIERE-5241 |
| 2022-03-24T10:11 | i9 | WhereClause | IDEMPIERE-5241 |
| 2022-03-24T10:11 | i9 | WhereClause | IDEMPIERE-5241 |
| 2022-03-24T10:11 | i9 | WhereClause | IDEMPIERE-5241 |
| 2020-08-04T01:00 | i7.1z | NAME | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_chartdatasource.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
