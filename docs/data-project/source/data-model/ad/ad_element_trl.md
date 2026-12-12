---
title: "AD_ELEMENT_TRL"
order: 43
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.5520e1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_ELEMENT_TRL

Area [AD](../../../source/data-model/ad/index.md) · class **translation** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

20 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | type | required | notes |
|---|---|---|---|
| `ad_element_id` | numeric(10,0) | yes |  |
| `ad_language` | character varying(6) | yes |  |
| `ad_client_id` | numeric(10,0) | yes |  |
| `ad_org_id` | numeric(10,0) | yes |  |
| `isactive` | character(1) | yes | default `'Y'::bpchar` |
| `created` | timestamp without time zone | yes | default `now()` |
| `createdby` | numeric(10,0) | yes |  |
| `updated` | timestamp without time zone | yes | default `now()` |
| `updatedby` | numeric(10,0) | yes |  |
| `name` | character varying(60) | yes |  |
| `printname` | character varying(60) | yes |  |
| `description` | character varying(255) |  |  |
| `help` | character varying(2000) |  |  |
| `po_name` | character varying(60) |  |  |
| `po_printname` | character varying(60) |  |  |
| `po_description` | character varying(255) |  |  |
| `po_help` | character varying(2000) |  |  |
| `istranslated` | character(1) | yes | default `'N'::bpchar` |
| `ad_element_trl_uu` | character varying(36) |  | default `NULL::character varying` |
| `placeholder` | character varying(255) |  | default `NULL::character varying` |

key is given for 2 of 20 rows only: `ad_element_id` (PK → [AD_ELEMENT](../../../source/data-model/ad/ad_element.md)); `ad_language` (PK → [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md)).

## Check constraints

| name | expression |
|---|---|
| `ad_element_trl.ad_element_trl_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_element_trl.ad_element_trl_istranslated_check` | `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ELEMENT](../../../source/data-model/ad/ad_element.md) | ad_element_trl.ad_element_id → ad_element.ad_element_id | CASCADE |
| [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) | ad_element_trl.ad_language → ad_language.ad_language | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_ELEMENT ||--o{ AD_ELEMENT_TRL : ""
  AD_LANGUAGE ||--o{ AD_ELEMENT_TRL : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 3 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base.process` | read, insert, update |
| routine | [AD_Synchronize](../../../source/logic/ad_synchronize.md) | read, insert |
| component | `org.adempiere.base` | read |
| component | `org.adempiere.ui` | read |
| component | `org.adempiere.ui.zk` | read |

## Schema history

43 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PO_NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PRINTNAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PO_PRINTNAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_10_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_element_trl.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
