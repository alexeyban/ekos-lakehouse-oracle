---
title: "C_DUNNINGRUN"
order: 85
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.7c5f16
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_DUNNINGRUN

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_DunningRun`, access level 3 - Client - Org.

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_dunningrun_id` | Dunning Run | numeric(10,0) | PK | yes |  | Dunning Run |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `dunningdate` | Dunning Date | timestamp without time zone |  | yes |  | Date of Dunning |
| `c_dunninglevel_id` | Dunning Level | numeric(10,0) | → [C_DUNNINGLEVEL](../../../source/data-model/c/c_dunninglevel.md) |  |  | Dunning Level |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `sendit` | Send | character(1) |  |  |  | Send |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `c_dunning_id` | Dunning | numeric(10,0) | → [C_DUNNING](../../../source/data-model/c/c_dunning.md) | yes |  | Dunning Rules for overdue invoices; default `NULL::numeric` |
| `c_dunningrun_uu` | C_DunningRun_UU | character varying(36) |  |  |  | C_DunningRun_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `c_dunningrun.c_dunningrun_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_dunningrun.c_dunningrun_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_DUNNING](../../../source/data-model/c/c_dunning.md) | c_dunningrun.c_dunning_id → c_dunning.c_dunning_id | NO ACTION |
| [C_DUNNINGLEVEL](../../../source/data-model/c/c_dunninglevel.md) | c_dunningrun.c_dunninglevel_id → c_dunninglevel.c_dunninglevel_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_DUNNINGRUNENTRY](../../../source/data-model/c/c_dunningrunentry.md) | c_dunningrunentry.c_dunningrun_id → c_dunningrun.c_dunningrun_id | CASCADE |

```mermaid
erDiagram
  C_DUNNING ||--o{ C_DUNNINGRUN : ""
  C_DUNNINGLEVEL ||--o{ C_DUNNINGRUN : ""
  C_DUNNINGRUN ||--o{ C_DUNNINGRUNENTRY : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base.process` | read |
| routine | `c_dunning_header_v` | read |
| routine | `c_dunning_header_vt` | read |

## Schema history

12 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_DUNNINGRUN_UU | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_dunningrun.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
