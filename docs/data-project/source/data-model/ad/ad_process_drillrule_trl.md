---
title: "AD_PROCESS_DRILLRULE_TRL"
order: 132
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.325915
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_PROCESS_DRILLRULE_TRL

Area [AD](../../../source/data-model/ad/index.md) · class **translation** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes |  |  |  |  |
| `ad_language` | character varying(6) | PK | yes |  |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes |  |  |  |  |
| `created` | timestamp without time zone |  | yes |  |  |  |  |
| `createdby` | numeric(10,0) |  | yes |  |  |  |  |
| `description` | character varying(255) |  |  |  |  |  |  |
| `isactive` | character(1) |  | yes |  |  |  |  |
| `istranslated` | character(1) |  | yes |  |  |  |  |
| `ad_process_drillrule_trl_uu` | character varying(36) |  |  |  |  |  |  |
| `name` | character varying(255) |  | yes |  |  |  |  |
| `updated` | timestamp without time zone |  | yes |  |  |  |  |
| `updatedby` | numeric(10,0) |  | yes |  |  |  |  |
| `ad_process_drillrule_id` | numeric(10,0) | PK | yes |  |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2022-12-23T10:59 | iD10 | `add_constraint` |  | IDEMPIERE-5302 |
| 2022-12-23T10:59 | iD10 | `add_constraint` |  | IDEMPIERE-5302 |
| 2022-07-08T17:47 | iD10 | `add_column` | IsActive | IDEMPIERE-5302 |
| 2022-07-08T17:47 | iD10 | `add_column` | AD_Process_DrillRule_Trl_UU | IDEMPIERE-5302 |
| 2022-07-08T17:47 | iD10 | `add_constraint` |  | IDEMPIERE-5302 |
| 2022-07-08T17:47 | iD10 | `add_column` | AD_Org_ID | IDEMPIERE-5302 |
| 2022-07-08T17:47 | iD10 | `add_column` | Created | IDEMPIERE-5302 |
| 2022-07-08T17:47 | iD10 | `add_column` | UpdatedBy | IDEMPIERE-5302 |
| 2022-07-08T17:47 | iD10 | `add_column` | IsActive | IDEMPIERE-5302 |
| 2022-07-08T17:47 | iD10 | `add_constraint` |  | IDEMPIERE-5302 |
| 2022-07-08T17:47 | iD10 | `add_column` | UpdatedBy | IDEMPIERE-5302 |
| 2022-07-08T17:47 | iD10 | `add_constraint` |  | IDEMPIERE-5302 |
| 2022-07-08T17:47 | iD10 | `add_column` | AD_Process_DrillRule_ID | IDEMPIERE-5302 |
| 2022-07-08T17:47 | iD10 | `add_column` | Updated | IDEMPIERE-5302 |
| 2022-07-08T17:47 | iD10 | `add_column` | AD_Process_DrillRule_ID | IDEMPIERE-5302 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

## Notes

<!-- ekos:manual id="table.ad_process_drillrule_trl.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
