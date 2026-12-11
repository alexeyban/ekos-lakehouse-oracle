---
title: "AD_PRINTLABELLINE"
order: 123
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.1fb70e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_PRINTLABELLINE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_PrintLabelLine`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_printlabelline_id` | numeric(10,0) | PK | yes | Print Label Line |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_printlabel_id` | numeric(10,0) |  | yes | Print Label | [AD_PRINTLABEL](../../../source/data-model/ad/ad_printlabel.md) |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `seqno` | numeric(10,0) |  | yes | Sequence |  |  |  |
| `labelformattype` | character(1) |  | yes | Label Format Type |  |  |  |
| `printname` | character varying(60) |  |  | Print Text |  |  |  |
| `ad_column_id` | numeric(10,0) |  |  | Column | [AD_COLUMN](../../../source/data-model/ad/ad_column.md) |  |  |
| `ad_labelprinterfunction_id` | numeric(10,0) |  | yes | Label printer Function | [AD_LABELPRINTERFUNCTION](../../../source/data-model/ad/ad_labelprinterfunction.md) |  |  |
| `xposition` | numeric(10,0) |  | yes | X Position |  |  |  |
| `yposition` | numeric(10,0) |  | yes | Y Position |  |  |  |
| `ad_printlabelline_uu` | character varying(36) |  |  | AD_PrintLabelLine_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.ad_printlabelline.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
