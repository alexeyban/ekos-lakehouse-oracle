---
title: "HR_LISTLINE"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.4bed50
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# HR_LISTLINE

Area [HR](../../../source/data-model/hr/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_HR_ListLine`, access level 3 - Client - Org.

## Columns

21 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | notes |
|---|---|---|---|---|
| `name` | Name | character varying(60) |  | Alphanumeric identifier of the entity |
| `ad_org_id` | Organization | numeric(10,0) | yes | Organizational entity within tenant |
| `col_1` | Col_1 | numeric |  | Col_1 |
| `col_2` | Col_2 | numeric |  | Col_2 |
| `col_3` | Col_3 | numeric |  | Col_3 |
| `col_4` | Col_4 | numeric |  | Col_4 |
| `col_5` | Col_5 | numeric |  | Col_5 |
| `col_6` | Col_6 | numeric |  | Col_6 |
| `col_7` | Col_7 | numeric |  | Col_7 |
| `col_8` | Col_8 | numeric |  | Col_8 |
| `created` | Created | timestamp without time zone | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | yes | User who created this records |
| `hr_listline_id` | Payroll List Line | numeric(10,0) | yes | Payroll List Line |
| `hr_listversion_id` | Payroll List Version | numeric(10,0) |  | Payroll List Version |
| `isactive` | Active | character(1) | yes | The record is active in the system |
| `maxvalue` | Max Value | numeric | yes | Max Value |
| `minvalue` | Min Value | numeric | yes | Min Value |
| `updated` | Updated | timestamp without time zone | yes | Date this record was updated; default `statement_timestamp()` |
| `ad_client_id` | Tenant | numeric(10,0) | yes | Tenant for this installation. |
| `updatedby` | Updated By | numeric(10,0) | yes | User who updated this records |
| `hr_listline_uu` | HR_ListLine_UU | character varying(36) |  | HR_ListLine_UU; default `NULL::character varying` |

key is given for 2 of 21 rows only: `hr_listline_id` (PK); `hr_listversion_id` (→ [HR_LISTVERSION](../../../source/data-model/hr/hr_listversion.md)).

values is given for 1 of 21 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `hr_listline.hr_listline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [HR_LISTVERSION](../../../source/data-model/hr/hr_listversion.md) | hr_listline.hr_listversion_id → hr_listversion.hr_listversion_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  HR_LISTVERSION ||--o{ HR_LISTLINE : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

18 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HR_LISTLINE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.hr_listline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
