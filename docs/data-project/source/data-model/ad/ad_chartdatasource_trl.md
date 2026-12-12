---
title: "AD_CHARTDATASOURCE_TRL"
order: 24
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.dfd313
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_CHARTDATASOURCE_TRL

Area [AD](../../../source/data-model/ad/index.md) · class **translation** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

12 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | type | key | required | notes |
|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes |  |
| `ad_chartdatasource_id` | numeric(10,0) | PK → [AD_CHARTDATASOURCE](../../../source/data-model/ad/ad_chartdatasource.md) | yes |  |
| `ad_chartdatasource_trl_uu` | character varying(36) |  |  | default `NULL::character varying` |
| `ad_language` | character varying(6) | PK → [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) | yes |  |
| `ad_org_id` | numeric(10,0) |  | yes |  |
| `created` | timestamp without time zone |  | yes | default `statement_timestamp()` |
| `createdby` | numeric(10,0) |  | yes |  |
| `isactive` | character(1) |  | yes | default `'Y'::bpchar` |
| `istranslated` | character(1) |  | yes |  |
| `name` | character varying(60) |  | yes |  |
| `updated` | timestamp without time zone |  | yes | default `statement_timestamp()` |
| `updatedby` | numeric(10,0) |  | yes |  |

## Check constraints

| name | expression |
|---|---|
| `ad_chartdatasource_trl.ad_chartdatasource_trl_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_chartdatasource_trl.ad_chartdatasource_trl_istranslated_check` | `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CHARTDATASOURCE](../../../source/data-model/ad/ad_chartdatasource.md) | ad_chartdatasource_trl.ad_chartdatasource_id → ad_chartdatasource.ad_chartdatasource_id | CASCADE |
| [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) | ad_chartdatasource_trl.ad_language → ad_language.ad_language | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_CHARTDATASOURCE ||--o{ AD_CHARTDATASOURCE_TRL : ""
  AD_LANGUAGE ||--o{ AD_CHARTDATASOURCE_TRL : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Schema history

44 change(s); the latest:

release: iD10 (all 15 rows).

tickets: IDEMPIERE-5418 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2022-10-13T13:10 | `drop_constraint` |  |
| 2022-10-13T13:10 | `modify_column` | AD_ChartDatasource_ID |
| 2022-10-13T13:10 | `drop_constraint` |  |
| 2022-10-13T13:10 | `add_constraint` |  |
| 2022-10-13T13:10 | `add_constraint` |  |
| 2022-10-13T13:10 | `modify_column` | AD_ChartDatasource_ID |
| 2022-09-13T12:53 | `add_constraint` |  |
| 2022-09-13T12:53 | `add_constraint` |  |
| 2022-09-12T15:58 | `add_column` | IsActive |
| 2022-09-12T15:58 | `add_column` | AD_ChartDatasource_ID |
| 2022-09-12T15:58 | `add_column` | UpdatedBy |
| 2022-09-12T15:58 | `add_column` | Updated |
| 2022-09-12T15:58 | `add_column` | AD_Language |
| 2022-09-12T15:58 | `add_constraint` |  |
| 2022-09-12T15:58 | `add_column` | AD_Org_ID |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_chartdatasource_trl.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
