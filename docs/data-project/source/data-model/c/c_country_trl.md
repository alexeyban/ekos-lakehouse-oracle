---
title: "C_COUNTRY_TRL"
order: 67
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.e8cbc6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_COUNTRY_TRL

Area [C](../../../source/data-model/c/index.md) · class **translation** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

23 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | type | required | notes |
|---|---|---|---|
| `c_country_id` | numeric(10,0) | yes |  |
| `ad_language` | character varying(6) | yes |  |
| `ad_client_id` | numeric(10,0) | yes |  |
| `ad_org_id` | numeric(10,0) | yes |  |
| `isactive` | character(1) | yes | default `'Y'::bpchar` |
| `created` | timestamp without time zone | yes | default `now()` |
| `createdby` | numeric(10,0) | yes |  |
| `updated` | timestamp without time zone | yes | default `now()` |
| `updatedby` | numeric(10,0) | yes |  |
| `istranslated` | character(1) | yes | default `'N'::bpchar` |
| `name` | character varying(60) | yes |  |
| `description` | character varying(255) |  |  |
| `regionname` | character varying(60) |  |  |
| `c_country_trl_uu` | character varying(36) |  | default `NULL::character varying` |
| `placeholderaddress1` | character varying(255) |  | ⚠️ may hold personal data (postal address); default `NULL::character varying` |
| `placeholderaddress2` | character varying(255) |  | ⚠️ may hold personal data (postal address); default `NULL::character varying` |
| `placeholderaddress3` | character varying(255) |  | ⚠️ may hold personal data (postal address); default `NULL::character varying` |
| `placeholderaddress4` | character varying(255) |  | ⚠️ may hold personal data (postal address); default `NULL::character varying` |
| `placeholderaddress5` | character varying(255) |  | ⚠️ may hold personal data (postal address); default `NULL::character varying` |
| `placeholdercity` | character varying(255) |  | default `NULL::character varying` |
| `placeholdercomments` | character varying(255) |  | default `NULL::character varying` |
| `placeholderpostal` | character varying(255) |  | default `NULL::character varying` |
| `placeholderpostal_add` | character varying(255) |  | default `NULL::character varying` |

key is given for 2 of 23 rows only: `c_country_id` (PK → [C_COUNTRY](../../../source/data-model/c/c_country.md)); `ad_language` (PK → [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md)).

## Check constraints

| name | expression |
|---|---|
| `c_country_trl.c_country_trl_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_country_trl.c_country_trl_istranslated_check` | `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) | c_country_trl.ad_language → ad_language.ad_language | CASCADE |
| [C_COUNTRY](../../../source/data-model/c/c_country.md) | c_country_trl.c_country_id → c_country.c_country_id | CASCADE |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_LANGUAGE ||--o{ C_COUNTRY_TRL : ""
  C_COUNTRY ||--o{ C_COUNTRY_TRL : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Schema history

66 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_COUNTRY_TRL_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_13_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PLACEHOLDERADDRESS4 | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_8_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_10_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_country_trl.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
