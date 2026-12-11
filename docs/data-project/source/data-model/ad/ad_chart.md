---
title: "AD_CHART"
order: 22
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.441174
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_CHART

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Chart`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_chart_id` | numeric(10,0) | PK | yes | Chart |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `charttype` | character varying(2) |  | yes | Chart Type |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `isactive` | character(1) |  |  | Active |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `winheight` | numeric(10,0) |  |  | Window Height |  |  |  |
| `isdisplaylegend` | character(1) |  | yes | Display Legend |  |  |  |
| `chartorientation` | character(1) |  | yes | Orientation |  |  |  |
| `istimeseries` | character(1) |  | yes | Time Series |  |  |  |
| `timeunit` | character(1) |  |  | Time Unit |  |  |  |
| `timescope` | numeric(10,0) |  |  | Time Scope |  |  |  |
| `domainlabel` | character varying(60) |  |  | Domain Label |  |  |  |
| `rangelabel` | character varying(60) |  |  | Range Label |  |  |  |
| `ad_chart_uu` | character varying(36) |  |  | AD_Chart_UU |  |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_chart.ad_chart_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_chart.ad_chart_isdisplaylegend_check` | `isdisplaylegend = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_chart.ad_chart_istimeseries_check` | `istimeseries = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_chart.entitytype → ad_entitytype.entitytype | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_CHARTDATASOURCE](../../../source/data-model/ad/ad_chartdatasource.md) | ad_chartdatasource.ad_chart_id → ad_chart.ad_chart_id | NO ACTION |
| [AD_CHART_TRL](../../../source/data-model/ad/ad_chart_trl.md) | ad_chart_trl.ad_chart_id → ad_chart.ad_chart_id | CASCADE |
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | ad_column.ad_chart_id → ad_chart.ad_chart_id | NO ACTION |
| [AD_FIELD](../../../source/data-model/ad/ad_field.md) | ad_field.ad_chart_id → ad_chart.ad_chart_id | NO ACTION |
| [AD_USERDEF_FIELD](../../../source/data-model/ad/ad_userdef_field.md) | ad_userdef_field.ad_chart_id → ad_chart.ad_chart_id | NO ACTION |
| [PA_DASHBOARDCONTENT](../../../source/data-model/pa/pa_dashboardcontent.md) | pa_dashboardcontent.ad_chart_id → ad_chart.ad_chart_id | NO ACTION |

```mermaid
erDiagram
  AD_CHART ||--o{ AD_CHARTDATASOURCE : ""
  AD_CHART ||--o{ AD_CHART_TRL : ""
  AD_CHART ||--o{ AD_COLUMN : ""
  AD_CHART ||--o{ AD_FIELD : ""
  AD_CHART ||--o{ AD_USERDEF_FIELD : ""
  AD_CHART ||--o{ PA_DASHBOARDCONTENT : ""
  AD_ENTITYTYPE ||--o{ AD_CHART : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

57 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2020-08-04T01:00 | i7.1z | `modify_column` | CHARTTYPE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DOMAINLABEL | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_CHART_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CHARTTYPE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.ad_chart.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
