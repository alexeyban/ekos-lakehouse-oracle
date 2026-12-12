---
title: "AD_PRINTFORMAT_TRL"
order: 119
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.9b2ee1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_PRINTFORMAT_TRL

Area [AD](../../../source/data-model/ad/index.md) · class **translation** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

14 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | type | key | required | notes |
|---|---|---|---|---|
| `ad_printformat_id` | numeric(10,0) | PK → [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | yes | default `0` |
| `ad_language` | character varying(6) | PK → [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) | yes |  |
| `ad_client_id` | numeric(10,0) |  | yes |  |
| `ad_org_id` | numeric(10,0) |  | yes |  |
| `isactive` | character(1) |  | yes | default `'Y'::bpchar` |
| `created` | timestamp without time zone |  | yes | default `statement_timestamp()` |
| `createdby` | numeric(10,0) |  | yes |  |
| `updated` | timestamp without time zone |  | yes | default `statement_timestamp()` |
| `updatedby` | numeric(10,0) |  | yes |  |
| `name` | character varying(60) |  | yes |  |
| `description` | character varying(255) |  |  | default `NULL::character varying` |
| `istranslated` | character(1) |  | yes |  |
| `ad_printformat_trl_uu` | character varying(36) |  |  | default `NULL::character varying` |
| `filenamepattern` | character varying(255) |  |  | default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_printformat_trl.ad_printformat_trl_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_printformat_trl.ad_printformat_trl_istranslated_check` | `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) | ad_printformat_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | ad_printformat_trl.ad_printformat_id → ad_printformat.ad_printformat_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_LANGUAGE ||--o{ AD_PRINTFORMAT_TRL : ""
  AD_PRINTFORMAT ||--o{ AD_PRINTFORMAT_TRL : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.ui.zk` | read, update |  |  |

## Schema history

42 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2022-03-15T16:32 | i9 | `add_column` | FileNamePattern | IDEMPIERE-4753 |
| 2022-03-15T16:32 | i9 | `add_column` | FileNamePattern | IDEMPIERE-4753 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_LANGUAGE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_PRINTFORMAT_TRL_UU | IDEMPIERE-3862 |
| 2014-10-30T19:04 | i2.0z | `add_constraint` |  |  |
| 2014-10-30T19:04 | i2.0z | `add_constraint` |  |  |
| 2014-10-30T19:04 | i2.0z | `add_constraint` |  |  |
| 2014-10-30T19:04 | i2.0z | `add_constraint` |  |  |
| 2014-07-02T16:04 | i2.0z | `drop_constraint` |  |  |
| 2014-07-02T16:04 | i2.0z | `drop_constraint` |  |  |
| 2014-07-02T16:04 | i2.0z | `add_constraint` |  |  |
| 2014-07-02T16:04 | i2.0z | `add_constraint` |  |  |
| 2014-05-27T16:04 | i2.0z | `add_column` | Created | IDEMPIERE-1878 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_printformat_trl.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
