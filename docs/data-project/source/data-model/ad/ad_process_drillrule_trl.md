---
title: "AD_PROCESS_DRILLRULE_TRL"
order: 132
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.b317fa
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_PROCESS_DRILLRULE_TRL

Area [AD](../../../source/data-model/ad/index.md) · class **translation** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | type | key | required | notes |
|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes |  |
| `ad_language` | character varying(6) | PK → [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) | yes |  |
| `ad_org_id` | numeric(10,0) |  | yes |  |
| `created` | timestamp without time zone |  | yes | default `statement_timestamp()` |
| `createdby` | numeric(10,0) |  | yes |  |
| `description` | character varying(255) |  |  | default `NULL::character varying` |
| `isactive` | character(1) |  | yes | default `'Y'::bpchar` |
| `istranslated` | character(1) |  | yes |  |
| `ad_process_drillrule_trl_uu` | character varying(36) |  |  | default `NULL::character varying` |
| `name` | character varying(255) |  | yes |  |
| `updated` | timestamp without time zone |  | yes | default `statement_timestamp()` |
| `updatedby` | numeric(10,0) |  | yes |  |
| `ad_process_drillrule_id` | numeric(10,0) | PK → [AD_PROCESS_DRILLRULE](../../../source/data-model/ad/ad_process_drillrule.md) | yes |  |

## Check constraints

| name | expression |
|---|---|
| `ad_process_drillrule_trl.ad_process_drillrule_trl_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_process_drillrule_trl.ad_process_drillrule_trl_istranslated_check` | `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) | ad_process_drillrule_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_PROCESS_DRILLRULE](../../../source/data-model/ad/ad_process_drillrule.md) | ad_process_drillrule_trl.ad_process_drillrule_id → ad_process_drillrule.ad_process_drillrule_id | CASCADE |
| [AD_PROCESS_DRILLRULE](../../../source/data-model/ad/ad_process_drillrule.md) | ad_process_drillrule_trl.AD_Process_DrillRule_ID → ad_process_drillrule.ad_process_drillrule_id |  |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_LANGUAGE ||--o{ AD_PROCESS_DRILLRULE_TRL : ""
  AD_PROCESS_DRILLRULE ||--o{ AD_PROCESS_DRILLRULE_TRL : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Schema history

34 change(s); the latest:

release: iD10 (all 15 rows).

tickets: IDEMPIERE-5302 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2022-12-23T10:59 | `add_constraint` |  |
| 2022-12-23T10:59 | `add_constraint` |  |
| 2022-07-08T17:47 | `add_column` | IsActive |
| 2022-07-08T17:47 | `add_column` | AD_Process_DrillRule_Trl_UU |
| 2022-07-08T17:47 | `add_constraint` |  |
| 2022-07-08T17:47 | `add_column` | AD_Org_ID |
| 2022-07-08T17:47 | `add_column` | Created |
| 2022-07-08T17:47 | `add_column` | UpdatedBy |
| 2022-07-08T17:47 | `add_column` | IsActive |
| 2022-07-08T17:47 | `add_constraint` |  |
| 2022-07-08T17:47 | `add_column` | UpdatedBy |
| 2022-07-08T17:47 | `add_constraint` |  |
| 2022-07-08T17:47 | `add_column` | AD_Process_DrillRule_ID |
| 2022-07-08T17:47 | `add_column` | Updated |
| 2022-07-08T17:47 | `add_column` | AD_Process_DrillRule_ID |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_process_drillrule_trl.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
