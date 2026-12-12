---
title: "AD_PRINTLABELLINE"
order: 123
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.f35413
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_PRINTLABELLINE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_PrintLabelLine`, access level 6 - System - Client.

## Columns

18 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_printlabelline_id` | Print Label Line | numeric(10,0) | PK | yes |  | Print Label Line Format |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `ad_printlabel_id` | Print Label | numeric(10,0) | → [AD_PRINTLABEL](../../../source/data-model/ad/ad_printlabel.md) | yes |  | Label Format to print |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `seqno` | Sequence | numeric(10,0) |  | yes |  | Method of ordering records; lowest number comes first |
| `labelformattype` | Label Format Type | character(1) |  | yes | `F` Field, `T` Text | Label Format Type |
| `printname` | Print Text | character varying(60) |  |  |  | The label text to be printed on a document or correspondence. |
| `ad_column_id` | Column | numeric(10,0) | → [AD_COLUMN](../../../source/data-model/ad/ad_column.md) |  |  | Column in the table |
| `ad_labelprinterfunction_id` | Label printer Function | numeric(10,0) | → [AD_LABELPRINTERFUNCTION](../../../source/data-model/ad/ad_labelprinterfunction.md) | yes |  | Function of Label Printer |
| `xposition` | X Position | numeric(10,0) |  | yes |  | Absolute X (horizontal) position in 1/72 of an inch |
| `yposition` | Y Position | numeric(10,0) |  | yes |  | Absolute Y (vertical) position in 1/72 of an inch |
| `ad_printlabelline_uu` | AD_PrintLabelLine_UU | character varying(36) |  |  |  | AD_PrintLabelLine_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_printlabelline.ad_printlabelline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | ad_printlabelline.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_LABELPRINTERFUNCTION](../../../source/data-model/ad/ad_labelprinterfunction.md) | ad_printlabelline.ad_labelprinterfunction_id → ad_labelprinterfunction.ad_labelprinterfunction_id | NO ACTION |
| [AD_PRINTLABEL](../../../source/data-model/ad/ad_printlabel.md) | ad_printlabelline.ad_printlabel_id → ad_printlabel.ad_printlabel_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_PRINTLABELLINE_TRL](../../../source/data-model/ad/ad_printlabelline_trl.md) | ad_printlabelline_trl.ad_printlabelline_id → ad_printlabelline.ad_printlabelline_id | NO ACTION |

```mermaid
erDiagram
  AD_COLUMN ||--o{ AD_PRINTLABELLINE : ""
  AD_LABELPRINTERFUNCTION ||--o{ AD_PRINTLABELLINE : ""
  AD_PRINTLABEL ||--o{ AD_PRINTLABELLINE : ""
  AD_PRINTLABELLINE ||--o{ AD_PRINTLABELLINE_TRL : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `LABELFORMATTYPE` | `F` | Field |
| `LABELFORMATTYPE` | `T` | Text |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

19 change(s); the latest:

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
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_PRINTLABELLINE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PRINTNAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_printlabelline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
