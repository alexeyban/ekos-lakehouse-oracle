---
title: "AD_IMPFORMAT_ROW"
order: 59
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.044491
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_IMPFORMAT_ROW

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_ImpFormat_Row`, access level 6 - System - Client.

## Columns

23 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_impformat_row_id` | Format Field | numeric(10,0) | PK | yes |  | Format Field |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `ad_impformat_id` | Import Format | numeric(10,0) | → [AD_IMPFORMAT](../../../source/data-model/ad/ad_impformat.md) | yes |  | Import Format |
| `seqno` | Sequence | numeric(10,0) |  | yes |  | Method of ordering records; lowest number comes first |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `ad_column_id` | Column | numeric(10,0) | → [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | yes |  | Column in the table |
| `startno` | Start No | numeric(10,0) |  |  |  | Starting number/position |
| `endno` | End No | numeric(10,0) |  |  |  | End No |
| `datatype` | Data Type | character(1) |  | yes | `C` Constant, `D` Date, `N` Number, [1 more](#codes) | Type of data |
| `dataformat` | Data Format | character varying(20) |  |  |  | Format String in Java Notation, e.g. ddMMyy |
| `decimalpoint` | Decimal Point | character(1) |  | yes |  | Decimal Point in the data file - if any |
| `divideby100` | Divide by 100 | character(1) |  | yes | `Y` yes, `N` no | Divide number by 100 to get correct amount; default `'N'::bpchar` |
| `constantvalue` | Constant Value | character varying(60) |  |  |  | Constant value |
| `callout` | Callout | character varying(4000) |  |  |  | Fully qualified class names and method - separated by semicolons |
| `script` | Script | character varying(2000) |  |  |  | Dynamic Java Language Script to calculate result |
| `ad_impformat_row_uu` | AD_ImpFormat_Row_UU | character varying(36) |  |  |  | AD_ImpFormat_Row_UU; default `NULL::character varying` |
| `importprefix` | Import prefix | character varying(20) |  |  |  | This prefix will be added in front of import string if they are not empty; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_impformat_row.ad_impformat_row_divideby100_check` | `divideby100 = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_impformat_row.ad_impformat_row_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | ad_impformat_row.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_IMPFORMAT](../../../source/data-model/ad/ad_impformat.md) | ad_impformat_row.ad_impformat_id → ad_impformat.ad_impformat_id | CASCADE |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_COLUMN ||--o{ AD_IMPFORMAT_ROW : ""
  AD_IMPFORMAT ||--o{ AD_IMPFORMAT_ROW : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `DATATYPE` | `C` | Constant |
| `DATATYPE` | `D` | Date |
| `DATATYPE` | `N` | Number |
| `DATATYPE` | `S` | String |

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
| component | `org.adempiere.pipo.handlers` | read |  |  |

## Schema history

32 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-11-03T08:29 | iD11 | `create_index` |  | IDEMPIERE-5905 |
| 2023-11-03T08:29 | iD11 | `create_index` |  | IDEMPIERE-5905 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-08-30T11:00 | i8.2z | `modify_column` | Callout | IDEMPIERE-1575 |
| 2021-08-30T11:00 | i8.2z | `modify_column` | Callout | IDEMPIERE-1575 |
| 2021-03-08T10:00 | i8.2z | `add_column` | ImportPrefix | IDEMPIERE-4724 |
| 2021-03-08T10:00 | i8.2z | `add_column` | ImportPrefix | IDEMPIERE-4724 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_5_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_impformat_row.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
