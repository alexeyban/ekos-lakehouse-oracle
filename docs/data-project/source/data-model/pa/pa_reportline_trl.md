---
title: "PA_REPORTLINE_TRL"
order: 26
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.dfb54a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# PA_REPORTLINE_TRL

Area [PA](../../../source/data-model/pa/index.md) · class **translation** (proposed) · read from database `idempiere-db` (owner `adempiere`)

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
| `name` | character varying(255) |  | yes |  |
| `pa_reportline_id` | numeric(10,0) | PK → [PA_REPORTLINE](../../../source/data-model/pa/pa_reportline.md) | yes |  |
| `pa_reportline_trl_uu` | character varying(36) |  |  | default `NULL::character varying` |
| `updated` | timestamp without time zone |  | yes | default `statement_timestamp()` |
| `updatedby` | numeric(10,0) |  | yes |  |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.pa_reportline_trl.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
