---
title: "AD_IMPFORMAT_ROW"
order: 59
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0e02cb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_IMPFORMAT_ROW

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_ImpFormat_Row`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_impformat_row_id` | numeric(10,0) | PK | yes | Format Field |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_impformat_id` | numeric(10,0) |  | yes | Import Format | [AD_IMPFORMAT](../../../source/data-model/ad/ad_impformat.md) |  |  |
| `seqno` | numeric(10,0) |  | yes | Sequence |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `ad_column_id` | numeric(10,0) |  | yes | Column | [AD_COLUMN](../../../source/data-model/ad/ad_column.md) |  |  |
| `startno` | numeric(10,0) |  |  | Start No |  |  |  |
| `endno` | numeric(10,0) |  |  | End No |  |  |  |
| `datatype` | character(1) |  | yes | Data Type |  |  |  |
| `dataformat` | character varying(20) |  |  | Data Format |  |  |  |
| `decimalpoint` | character(1) |  | yes | Decimal Point |  |  |  |
| `divideby100` | character(1) |  | yes | Divide by 100 |  |  |  |
| `constantvalue` | character varying(60) |  |  | Constant Value |  |  |  |
| `callout` | character varying(4000) |  |  | Callout |  |  |  |
| `script` | character varying(2000) |  |  | Script |  |  |  |
| `ad_impformat_row_uu` | character varying(36) |  |  | AD_ImpFormat_Row_UU |  |  |  |
| `importprefix` | character varying(20) |  |  | Import prefix |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.ad_impformat_row.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
