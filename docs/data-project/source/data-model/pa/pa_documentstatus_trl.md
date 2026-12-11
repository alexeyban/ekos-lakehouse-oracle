---
title: "PA_DOCUMENTSTATUS_TRL"
order: 11
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.cf6ca5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# PA_DOCUMENTSTATUS_TRL

Area [PA](../../../source/data-model/pa/index.md) · class **translation** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes |  |  |  |  |
| `pa_documentstatus_id` | numeric(10,0) | PK | yes |  |  |  |  |
| `ad_language` | character varying(6) | PK | yes |  |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes |  |  |  |  |
| `created` | timestamp without time zone |  | yes |  |  |  |  |
| `createdby` | numeric(10,0) |  | yes |  |  |  |  |
| `isactive` | character(1) |  | yes |  |  |  |  |
| `istranslated` | character(1) |  | yes |  |  |  |  |
| `name` | character varying(60) |  | yes |  |  |  |  |
| `pa_documentstatus_trl_uu` | character varying(36) |  |  |  |  |  |  |
| `updated` | timestamp without time zone |  | yes |  |  |  |  |
| `updatedby` | numeric(10,0) |  | yes |  |  |  |  |
| `description` | character varying(255) |  |  |  |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `pa_documentstatus_trl.pa_documentstatus_trl_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_documentstatus_trl.pa_documentstatus_trl_istranslated_check` | `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) | pa_documentstatus_trl.ad_language → ad_language.ad_language | NO ACTION |
| [PA_DOCUMENTSTATUS](../../../source/data-model/pa/pa_documentstatus.md) | pa_documentstatus_trl.PA_DocumentStatus_ID → pa_documentstatus.pa_documentstatus_id |  |
| [PA_DOCUMENTSTATUS](../../../source/data-model/pa/pa_documentstatus.md) | pa_documentstatus_trl.pa_documentstatus_id → pa_documentstatus.pa_documentstatus_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_LANGUAGE ||--o{ PA_DOCUMENTSTATUS_TRL : ""
  PA_DOCUMENTSTATUS ||--o{ PA_DOCUMENTSTATUS_TRL : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

15 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2025-02-22T15:13 | iD12 | `add_column` | Help | IDEMPIERE-6435 |
| 2025-02-22T15:13 | iD12 | `add_column` | Help | IDEMPIERE-6435 |
| 2023-07-17T22:16 | iD11 | `add_column` | Description | IDEMPIERE-5767 |
| 2023-07-17T22:16 | iD11 | `add_column` | Description | IDEMPIERE-5767 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_LANGUAGE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PA_DOCUMENTSTATUS_TRL_UU | IDEMPIERE-3862 |
| 2017-04-11T22:21 | i4.1 | `add_constraint` |  | IDEMPIERE-3338 |
| 2017-04-11T22:21 | i4.1 | `create_table` |  | IDEMPIERE-3338 |
| 2017-04-11T22:21 | i4.1 | `add_constraint` |  | IDEMPIERE-3338 |
| 2017-04-11T22:21 | i4.1 | `add_constraint` |  | IDEMPIERE-3338 |
| 2017-04-11T22:21 | i4.1 | `create_table` |  | IDEMPIERE-3338 |
| 2017-04-11T22:21 | i4.1 | `add_constraint` |  | IDEMPIERE-3338 |
| 2017-04-11T22:21 | i4.1 | `add_constraint` |  | IDEMPIERE-3338 |
| 2017-04-11T22:21 | i4.1 | `add_constraint` |  | IDEMPIERE-3338 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

## Notes

<!-- ekos:manual id="table.pa_documentstatus_trl.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
