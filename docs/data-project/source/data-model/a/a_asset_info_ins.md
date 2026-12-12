---
title: "A_ASSET_INFO_INS"
order: 13
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.b86c67
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# A_ASSET_INFO_INS

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset_Info_Ins`, access level 3 - Client - Org.

## Columns

17 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | notes |
|---|---|---|---|---|
| `a_asset_info_ins_id` | A_Asset_Info_Ins_ID | numeric(10,0) | yes | A_Asset_Info_Ins_ID |
| `ad_client_id` | Tenant | numeric(10,0) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes | Organizational entity within tenant |
| `a_ins_value` | Asset Insurance Value | numeric |  | Asset Insurance Value |
| `a_policy_no` | Asset Policy No | character varying(100) |  | Asset Policy No |
| `a_replace_cost` | Asset Replace Cost | numeric |  | Asset Replace Cost |
| `createdby` | Created By | numeric(10,0) | yes | User who created this records |
| `text` | Description | character varying(510) |  | Description |
| `updatedby` | Updated By | numeric(10,0) | yes | User who updated this records |
| `updated` | Updated | timestamp without time zone | yes | Date this record was updated; default `statement_timestamp()` |
| `isactive` | Active | character(1) | yes | The record is active in the system |
| `created` | Created | timestamp without time zone | yes | Date this record was created; default `statement_timestamp()` |
| `a_renewal_date` | Asset Renewal Date | timestamp without time zone |  | Asset Renewal Date |
| `a_insurance_co` | Insurance Company | character varying(22) |  | Insurance Company |
| `a_ins_premium` | Asset Insurance Premium | numeric |  | Asset Insurance Premium |
| `a_asset_id` | Asset | numeric(10,0) | yes | Asset used internally or by customers |
| `a_asset_info_ins_uu` | A_Asset_Info_Ins_UU | character varying(36) |  | A_Asset_Info_Ins_UU; default `NULL::character varying` |

key is given for 1 of 17 rows only: `a_asset_info_ins_id` (PK).

values is given for 1 of 17 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `a_asset_info_ins.a_asset_info_ins_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

_None._

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

22 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_POLICY_NO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_ASSET_INFO_INS_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_INSURANCE_CO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | TEXT | IDEMPIERE-3862 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.a_asset_info_ins.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
