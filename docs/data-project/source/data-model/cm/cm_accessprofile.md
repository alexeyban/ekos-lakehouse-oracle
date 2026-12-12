---
title: "CM_ACCESSPROFILE"
order: 6
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.b47d4a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# CM_ACCESSPROFILE

Area [CM](../../../source/data-model/cm/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | type | required | notes |
|---|---|---|---|
| `cm_accessprofile_id` | numeric(10,0) | yes |  |
| `ad_client_id` | numeric(10,0) | yes |  |
| `ad_org_id` | numeric(10,0) | yes |  |
| `isactive` | character(1) | yes | default `'Y'::bpchar` |
| `created` | timestamp without time zone | yes | default `now()` |
| `createdby` | numeric(10,0) | yes |  |
| `updated` | timestamp without time zone | yes | default `now()` |
| `updatedby` | numeric(10,0) | yes |  |
| `name` | character varying(60) | yes |  |
| `description` | character varying(255) |  |  |
| `help` | character varying(2000) |  |  |
| `isexclude` | character(1) | yes | default `'Y'::bpchar` |
| `cm_accessprofile_uu` | character varying(36) |  | default `NULL::character varying` |

key is given for 1 of 13 rows only: `cm_accessprofile_id` (PK).

## Check constraints

| name | expression |
|---|---|
| `cm_accessprofile.cm_accessprofile_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `cm_accessprofile.cm_accessprofile_isexclude_check` | `isexclude = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

on delete: CASCADE (all 6 rows).

| table | columns |
|---|---|
| [CM_ACCESSCONTAINER](../../../source/data-model/cm/cm_accesscontainer.md) | cm_accesscontainer.cm_accessprofile_id → cm_accessprofile.cm_accessprofile_id |
| [CM_ACCESSLISTBPGROUP](../../../source/data-model/cm/cm_accesslistbpgroup.md) | cm_accesslistbpgroup.cm_accessprofile_id → cm_accessprofile.cm_accessprofile_id |
| [CM_ACCESSLISTROLE](../../../source/data-model/cm/cm_accesslistrole.md) | cm_accesslistrole.cm_accessprofile_id → cm_accessprofile.cm_accessprofile_id |
| [CM_ACCESSMEDIA](../../../source/data-model/cm/cm_accessmedia.md) | cm_accessmedia.cm_accessprofile_id → cm_accessprofile.cm_accessprofile_id |
| [CM_ACCESSNEWSCHANNEL](../../../source/data-model/cm/cm_accessnewschannel.md) | cm_accessnewschannel.cm_accessprofile_id → cm_accessprofile.cm_accessprofile_id |
| [CM_ACCESSSTAGE](../../../source/data-model/cm/cm_accessstage.md) | cm_accessstage.cm_accessprofile_id → cm_accessprofile.cm_accessprofile_id |

```mermaid
erDiagram
  CM_ACCESSPROFILE ||--o{ CM_ACCESSCONTAINER : ""
  CM_ACCESSPROFILE ||--o{ CM_ACCESSLISTBPGROUP : ""
  CM_ACCESSPROFILE ||--o{ CM_ACCESSLISTROLE : ""
  CM_ACCESSPROFILE ||--o{ CM_ACCESSMEDIA : ""
  CM_ACCESSPROFILE ||--o{ CM_ACCESSNEWSCHANNEL : ""
  CM_ACCESSPROFILE ||--o{ CM_ACCESSSTAGE : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

16 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CM_ACCESSPROFILE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HELP | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.cm_accessprofile.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
