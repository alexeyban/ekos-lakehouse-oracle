---
title: "EXP_FORMATLINE"
order: 2
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.afabcf
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# EXP_FORMATLINE

Area [EXP](../../../source/data-model/exp/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_EXP_FormatLine`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `exp_formatline_id` | numeric(10,0) | PK | yes | Format Line |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `value` | character varying(40) |  | yes | Search Key |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `exp_format_id` | numeric(10,0) |  |  | Export Format | [EXP_FORMAT](../../../source/data-model/exp/exp_format.md) |  |  |
| `position` | numeric(10,0) |  |  | Position |  |  |  |
| `ismandatory` | character(1) |  |  | Mandatory |  |  |  |
| `type` | character(1) |  | yes | Type |  |  |  |
| `ad_column_id` | numeric(10,0) |  |  | Column | [AD_COLUMN](../../../source/data-model/ad/ad_column.md) |  |  |
| `exp_embeddedformat_id` | numeric(10,0) |  |  | Embedded Format | [EXP_FORMAT](../../../source/data-model/exp/exp_format.md) |  |  |
| `ispartuniqueindex` | character(1) |  |  | Is Part Unique Index |  |  |  |
| `dateformat` | character varying(40) |  |  | Date Format |  |  |  |
| `exp_formatline_uu` | character varying(36) |  |  | EXP_FormatLine_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.exp_formatline.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
