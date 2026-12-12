---
title: "A_ASSET_INFO_OTH"
order: 15
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.00cdc4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# A_ASSET_INFO_OTH

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset_Info_Oth`, access level 3 - Client - Org.

## Columns

26 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | notes |
|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes | Organizational entity within tenant |
| `a_asset_id` | Asset | numeric(10,0) | yes | Asset used internally or by customers |
| `a_asset_info_oth_id` | A_Asset_Info_Oth_ID | numeric(10,0) | yes | A_Asset_Info_Oth_ID |
| `a_user1` | A_User1 | character varying(3) |  | A_User1 |
| `a_user10` | A_User10 | character varying(3) |  | A_User10 |
| `a_user11` | A_User11 | character varying(10) |  | A_User11 |
| `a_user12` | A_User12 | character varying(10) |  | A_User12 |
| `a_user13` | A_User13 | character varying(10) |  | A_User13 |
| `a_user14` | A_User14 | character varying(10) |  | A_User14 |
| `a_user15` | A_User15 | character varying(10) |  | A_User15 |
| `a_user2` | A_User2 | character varying(3) |  | A_User2 |
| `a_user3` | A_User3 | character varying(3) |  | A_User3 |
| `a_user4` | A_User4 | character varying(3) |  | A_User4 |
| `a_user5` | A_User5 | character varying(3) |  | A_User5 |
| `a_user6` | A_User6 | character varying(3) |  | A_User6 |
| `a_user7` | A_User7 | character varying(3) |  | A_User7 |
| `a_user8` | A_User8 | character varying(3) |  | A_User8 |
| `a_user9` | A_User9 | character varying(3) |  | A_User9 |
| `created` | Created | timestamp without time zone | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | yes | User who created this records |
| `isactive` | Active | character(1) | yes | The record is active in the system |
| `text` | Description | character varying(510) |  | Description |
| `updated` | Updated | timestamp without time zone | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) | yes | User who updated this records |
| `a_asset_info_oth_uu` | A_Asset_Info_Oth_UU | character varying(36) |  | A_Asset_Info_Oth_UU; default `NULL::character varying` |

key is given for 1 of 26 rows only: `ad_client_id` (PK).

values is given for 1 of 26 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `a_asset_info_oth.a_asset_info_oth_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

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

61 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_USER10 | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_13_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_14_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_7_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_15_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_11_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_10_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_USER1 | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_USER5 | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_6_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.a_asset_info_oth.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
