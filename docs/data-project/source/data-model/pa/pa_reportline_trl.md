---
title: "PA_REPORTLINE_TRL"
order: 26
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e5014d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# PA_REPORTLINE_TRL

Area [PA](../../../source/data-model/pa/index.md) · class **translation** (proposed) · read from database `idempiere-db` (owner `adempiere`)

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
| `name` | character varying(255) |  | yes |  |  |  |  |
| `pa_reportline_id` | numeric(10,0) | PK | yes |  |  |  |  |
| `pa_reportline_trl_uu` | character varying(36) |  |  |  |  |  |  |
| `updated` | timestamp without time zone |  | yes |  |  |  |  |
| `updatedby` | numeric(10,0) |  | yes |  |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `pa_reportline_trl.pa_reportline_trl_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportline_trl.pa_reportline_trl_istranslated_check` | `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) | pa_reportline_trl.ad_language → ad_language.ad_language | NO ACTION |
| [PA_REPORTLINE](../../../source/data-model/pa/pa_reportline.md) | pa_reportline_trl.pa_reportline_id → pa_reportline.pa_reportline_id | CASCADE |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_LANGUAGE ||--o{ PA_REPORTLINE_TRL : ""
  PA_REPORTLINE ||--o{ PA_REPORTLINE_TRL : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

12 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_LANGUAGE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PA_REPORTLINE_TRL_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2019-08-22T11:15 | i6.2z | `create_table` |  | IDEMPIERE-4032 |
| 2019-08-22T11:15 | i6.2z | `add_constraint` |  | IDEMPIERE-4032 |
| 2019-08-22T11:15 | i6.2z | `add_constraint` |  | IDEMPIERE-4032 |
| 2019-08-22T11:15 | i6.2z | `add_constraint` |  | IDEMPIERE-4032 |
| 2019-08-22T11:15 | i6.2z | `add_constraint` |  | IDEMPIERE-4032 |
| 2019-08-22T11:15 | i6.2z | `add_constraint` |  | IDEMPIERE-4032 |
| 2019-08-22T11:15 | i6.2z | `create_table` |  | IDEMPIERE-4032 |
| 2019-08-22T11:15 | i6.2z | `add_constraint` |  | IDEMPIERE-4032 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

## Notes

<!-- ekos:manual id="table.pa_reportline_trl.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
