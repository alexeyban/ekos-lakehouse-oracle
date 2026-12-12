---
title: "EXP_FORMATLINE"
order: 2
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.053d9e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# EXP_FORMATLINE

Area [EXP](../../../source/data-model/exp/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_EXP_FormatLine`, access level 6 - System - Client.

## Columns

21 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `exp_formatline_id` | Format Line | numeric(10,0) | PK | yes |  | Format Line |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `value` | Search Key | character varying(40) |  | yes |  | Search key for the record in the format required - must be unique |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `exp_format_id` | Export Format | numeric(10,0) | → [EXP_FORMAT](../../../source/data-model/exp/exp_format.md) (code) |  |  | Export Format |
| `position` | Position | numeric(10,0) |  |  |  | Position |
| `ismandatory` | Mandatory | character(1) |  |  | `Y` yes, `N` no | Data entry is required in this column |
| `type` | Type | character(1) |  | yes | `A` XML Attribute, `E` XML Element, `M` Embedded EXP Format, [1 more](#codes) | Type of Validation (SQL, Java Script, Java Language); default `'E'::bpchar` |
| `ad_column_id` | Column | numeric(10,0) | → [AD_COLUMN](../../../source/data-model/ad/ad_column.md) |  |  | Column in the table |
| `exp_embeddedformat_id` | Embedded Format | numeric(10,0) | → [EXP_FORMAT](../../../source/data-model/exp/exp_format.md) |  |  | Embedded Format |
| `ispartuniqueindex` | Is Part Unique Index | character(1) |  |  | `Y` yes, `N` no | Is Part Unique Index; default `'N'::bpchar` |
| `dateformat` | Date Format | character varying(40) |  |  |  | Date format used in the input format |
| `exp_formatline_uu` | EXP_FormatLine_UU | character varying(36) |  |  |  | EXP_FormatLine_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `exp_formatline.exp_formatline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `exp_formatline.exp_formatline_ismandatory_check` | `ismandatory = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `exp_formatline.exp_formatline_ispartuniqueindex_check` | `ispartuniqueindex = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | exp_formatline.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [EXP_FORMAT](../../../source/data-model/exp/exp_format.md) | exp_formatline.exp_embeddedformat_id → exp_format.exp_format_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_COLUMN ||--o{ EXP_FORMATLINE : ""
  EXP_FORMAT ||--o{ EXP_FORMATLINE : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `TYPE` | `A` | XML Attribute |
| `TYPE` | `E` | XML Element |
| `TYPE` | `M` | Embedded EXP Format |
| `TYPE` | `R` | Referenced EXP Format |

## How it changes

- updates: **po_only**
- deletes: **deleted_by_app**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

38 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | EXP_FORMATLINE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.AD_Column_ID.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.exp_formatline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
