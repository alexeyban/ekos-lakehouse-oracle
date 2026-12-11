---
title: "AD_CHARTDATASOURCE_TRL"
order: 24
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.1d44ea
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_CHARTDATASOURCE_TRL

Area [AD](../../../source/data-model/ad/index.md) · class **translation** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes |  |  |  |  |
| `ad_chartdatasource_id` | numeric(10,0) | PK | yes |  |  |  |  |
| `ad_chartdatasource_trl_uu` | character varying(36) |  |  |  |  |  |  |
| `ad_language` | character varying(6) | PK | yes |  |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes |  |  |  |  |
| `created` | timestamp without time zone |  | yes |  |  |  |  |
| `createdby` | numeric(10,0) |  | yes |  |  |  |  |
| `isactive` | character(1) |  | yes |  |  |  |  |
| `istranslated` | character(1) |  | yes |  |  |  |  |
| `name` | character varying(60) |  | yes |  |  |  |  |
| `updated` | timestamp without time zone |  | yes |  |  |  |  |
| `updatedby` | numeric(10,0) |  | yes |  |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2022-10-13T13:10 | iD10 | `drop_constraint` |  | IDEMPIERE-5418 |
| 2022-10-13T13:10 | iD10 | `modify_column` | AD_ChartDatasource_ID | IDEMPIERE-5418 |
| 2022-10-13T13:10 | iD10 | `drop_constraint` |  | IDEMPIERE-5418 |
| 2022-10-13T13:10 | iD10 | `add_constraint` |  | IDEMPIERE-5418 |
| 2022-10-13T13:10 | iD10 | `add_constraint` |  | IDEMPIERE-5418 |
| 2022-10-13T13:10 | iD10 | `modify_column` | AD_ChartDatasource_ID | IDEMPIERE-5418 |
| 2022-09-13T12:53 | iD10 | `add_constraint` |  | IDEMPIERE-5418 |
| 2022-09-13T12:53 | iD10 | `add_constraint` |  | IDEMPIERE-5418 |
| 2022-09-12T15:58 | iD10 | `add_column` | IsActive | IDEMPIERE-5418 |
| 2022-09-12T15:58 | iD10 | `add_column` | AD_ChartDatasource_ID | IDEMPIERE-5418 |
| 2022-09-12T15:58 | iD10 | `add_column` | UpdatedBy | IDEMPIERE-5418 |
| 2022-09-12T15:58 | iD10 | `add_column` | Updated | IDEMPIERE-5418 |
| 2022-09-12T15:58 | iD10 | `add_column` | AD_Language | IDEMPIERE-5418 |
| 2022-09-12T15:58 | iD10 | `add_constraint` |  | IDEMPIERE-5418 |
| 2022-09-12T15:58 | iD10 | `add_column` | AD_Org_ID | IDEMPIERE-5418 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

## Notes

<!-- ekos:manual id="table.ad_chartdatasource_trl.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
