---
title: "C_REMUNERATION"
order: 151
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.0fce68
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_REMUNERATION

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Remuneration`, access level 2 - Client.

## Columns

18 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `c_remuneration_id` | Remuneration | numeric(10,0) | yes |  | Wage or Salary |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  | Comment or Hint |
| `remunerationtype` | Remuneration Type | character(1) | yes | `B` Bi-Weekly, `D` Daily, `H` Hourly, [3 more](#codes) | Type of Remuneration |
| `standardhours` | Standard Hours | numeric(10,0) | yes |  | Standard Work Hours based on Remuneration Type; default `0` |
| `grossramt` | Gross Amount | numeric | yes |  | Gross Remuneration Amount; default `0` |
| `grossrcost` | Gross Cost | numeric | yes |  | Gross Remuneration Costs; default `0` |
| `overtimeamt` | Overtime Amount | numeric | yes |  | Hourly Overtime Rate; default `0` |
| `overtimecost` | Overtime Cost | numeric | yes |  | Hourly Overtime Cost; default `0` |
| `c_remuneration_uu` | C_Remuneration_UU | character varying(36) |  |  | C_Remuneration_UU; default `NULL::character varying` |

key is given for 1 of 18 rows only: `c_remuneration_id` (PK).

## Check constraints

| name | expression |
|---|---|
| `c_remuneration.c_remuneration_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_JOBREMUNERATION](../../../source/data-model/c/c_jobremuneration.md) | c_jobremuneration.c_remuneration_id → c_remuneration.c_remuneration_id | NO ACTION |
| [C_USERREMUNERATION](../../../source/data-model/c/c_userremuneration.md) | c_userremuneration.c_remuneration_id → c_remuneration.c_remuneration_id | NO ACTION |

```mermaid
erDiagram
  C_REMUNERATION ||--o{ C_JOBREMUNERATION : ""
  C_REMUNERATION ||--o{ C_USERREMUNERATION : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `REMUNERATIONTYPE` | `B` | Bi-Weekly |
| `REMUNERATIONTYPE` | `D` | Daily |
| `REMUNERATIONTYPE` | `H` | Hourly |
| `REMUNERATIONTYPE` | `M` | Monthly |
| `REMUNERATIONTYPE` | `T` | Twice Monthly |
| `REMUNERATIONTYPE` | `W` | Weekly |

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
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_REMUNERATION_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HELP | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_remuneration.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
