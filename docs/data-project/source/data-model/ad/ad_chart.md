---
title: "AD_CHART"
order: 22
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.f4cb3a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_CHART

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Chart`, access level 6 - System - Client.

## Columns

21 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `ad_chart_id` | Chart | numeric(10,0) | yes |  | Chart |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `charttype` | Chart Type | character varying(2) | yes | `AC` Area Chart, `AS` Stacked Area Chart, `B3` 3D Bar Chart, [9 more](#codes) | Type of chart to render |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `description` | Description | character varying(255) |  |  | Optional short description of the record; default `NULL::character varying` |
| `isactive` | Active | character(1) |  | `Y` yes, `N` no | The record is active in the system; default `NULL::bpchar` |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `winheight` | Window Height | numeric(10,0) |  |  | Window Height; default `NULL::numeric` |
| `isdisplaylegend` | Display Legend | character(1) | yes | `Y` yes, `N` no | Display chart legend; default `'Y'::bpchar` |
| `chartorientation` | Orientation | character(1) | yes | `H` Horizontal, `V` Vertical | The orientation of the chart.; default `'V'::bpchar` |
| `istimeseries` | Time Series | character(1) | yes | `Y` yes, `N` no | The domain data for the chart is organised by time.; default `'N'::bpchar` |
| `timeunit` | Time Unit | character(1) |  | `D` Day, `M` Month, `Q` Quarter, [2 more](#codes) | The unit of time for grouping chart data.; default `NULL::bpchar` |
| `timescope` | Time Scope | numeric(10,0) |  |  | The number of time units to include the chart result. |
| `domainlabel` | Domain Label | character varying(60) |  |  | Label for the domain axis.; default `NULL::character varying` |
| `rangelabel` | Range Label | character varying(60) |  |  | Label for the range axis.; default `NULL::character varying` |
| `ad_chart_uu` | AD_Chart_UU | character varying(36) |  |  | AD_Chart_UU; default `NULL::character varying` |
| `entitytype` | Entity Type | character varying(40) | yes |  | Dictionary Entity Type; Determines ownership and synchronization; default `'U'::character varying` |

key is given for 2 of 21 rows only: `ad_chart_id` (PK); `entitytype` (→ [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md)).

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

## Codes

The values the application's code names for 3 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `CHARTORIENTATION` | `H` | Horizontal |
| `CHARTORIENTATION` | `V` | Vertical |
| `CHARTTYPE` | `AC` | Area Chart |
| `CHARTTYPE` | `AS` | Stacked Area Chart |
| `CHARTTYPE` | `B3` | 3D Bar Chart |
| `CHARTTYPE` | `B4` | 3D Stacked Bar Chart |
| `CHARTTYPE` | `BC` | Bar Chart |
| `CHARTTYPE` | `BS` | Stacked Bar Chart |
| `CHARTTYPE` | `L3` | 3D Line Chart |
| `CHARTTYPE` | `LC` | Line Chart |
| `CHARTTYPE` | `P3` | 3D Pie Chart |
| `CHARTTYPE` | `PC` | Pie Chart |
| `CHARTTYPE` | `RC` | Ring Chart |
| `CHARTTYPE` | `WC` | Waterfall Chart |
| `TIMEUNIT` | `D` | Day |
| `TIMEUNIT` | `M` | Month |
| `TIMEUNIT` | `Q` | Quarter |
| `TIMEUNIT` | `W` | Week |
| `TIMEUNIT` | `Y` | Year |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

57 change(s); the latest:

release: i7.1z (all 15 rows).

tickets: IDEMPIERE-3862 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2020-08-04T01:00 | `modify_column` | CHARTTYPE |
| 2020-08-04T01:00 | `drop_column` | tmp_col_5_tmp |
| 2020-08-04T01:00 | `drop_column` | tmp_col_3_tmp |
| 2020-08-04T01:00 | `drop_column` | tmp_col_2_tmp |
| 2020-08-04T01:00 | `add_column` | tmp_col_4_tmp |
| 2020-08-04T01:00 | `drop_column` | tmp_col_1_tmp |
| 2020-08-04T01:00 | `modify_column` | DESCRIPTION |
| 2020-08-04T01:00 | `modify_column` | NAME |
| 2020-08-04T01:00 | `modify_column` | DOMAINLABEL |
| 2020-08-04T01:00 | `add_column` | tmp_col_2_tmp |
| 2020-08-04T01:00 | `modify_column` | AD_CHART_UU |
| 2020-08-04T01:00 | `modify_column` | NAME |
| 2020-08-04T01:00 | `drop_column` | tmp_col_6_tmp |
| 2020-08-04T01:00 | `modify_column` | CHARTTYPE |
| 2020-08-04T01:00 | `add_column` | tmp_col_3_tmp |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_chart.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
