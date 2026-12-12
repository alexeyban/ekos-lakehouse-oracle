---
title: "AD_REPORTVIEW"
order: 151
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.ef2ab6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_REPORTVIEW

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_ReportView`, access level 6 - System - Client.

## Columns

15 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_reportview_id` | Report View | numeric(10,0) | PK | yes | View used to generate this report |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) | yes | Database Table information |
| `whereclause` | Sql WHERE | character varying(2000) |  |  | Fully qualified SQL WHERE clause |
| `orderbyclause` | Sql ORDER BY | character varying(2000) |  |  | Fully qualified ORDER BY clause |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes | Dictionary Entity Type; Determines ownership and synchronization; default `'D'::character varying` |
| `ad_reportview_uu` | AD_ReportView_UU | character varying(36) |  |  | AD_ReportView_UU; default `NULL::character varying` |

values is given for 1 of 15 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `ad_reportview.ad_reportview_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_reportview.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_reportview.ad_table_id → ad_table.ad_table_id | CASCADE |

**Declared — referenced by**

on delete: NO ACTION (all 7 rows).

| table | columns |
|---|---|
| [AD_PACKAGE_EXP_COMMON](../../../source/data-model/ad/ad_package_exp_common.md) | ad_package_exp_common.ad_reportview_id → ad_reportview.ad_reportview_id |
| [AD_PACKAGE_EXP_DETAIL](../../../source/data-model/ad/ad_package_exp_detail.md) | ad_package_exp_detail.ad_reportview_id → ad_reportview.ad_reportview_id |
| [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | ad_printformat.ad_reportview_id → ad_reportview.ad_reportview_id |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_process.ad_reportview_id → ad_reportview.ad_reportview_id |
| [AD_PROCESS_DRILLRULE](../../../source/data-model/ad/ad_process_drillrule.md) | ad_process_drillrule.ad_reportview_id → ad_reportview.ad_reportview_id |
| [AD_REPORTVIEW_COL](../../../source/data-model/ad/ad_reportview_col.md) | ad_reportview_col.ad_reportview_id → ad_reportview.ad_reportview_id |
| [AD_REPORTVIEW_COLUMN](../../../source/data-model/ad/ad_reportview_column.md) | ad_reportview_column.ad_reportview_id → ad_reportview.ad_reportview_id |

```mermaid
erDiagram
  AD_ENTITYTYPE ||--o{ AD_REPORTVIEW : ""
  AD_REPORTVIEW ||--o{ AD_PACKAGE_EXP_COMMON : ""
  AD_REPORTVIEW ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_REPORTVIEW ||--o{ AD_PRINTFORMAT : ""
  AD_REPORTVIEW ||--o{ AD_PROCESS : ""
  AD_REPORTVIEW ||--o{ AD_PROCESS_DRILLRULE : ""
  AD_REPORTVIEW ||--o{ AD_REPORTVIEW_COL : ""
  AD_REPORTVIEW ||--o{ AD_REPORTVIEW_COLUMN : ""
  AD_TABLE ||--o{ AD_REPORTVIEW : ""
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

## Schema history

24 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ORDERBYCLAUSE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_REPORTVIEW_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_reportview.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
