---
title: "A_ASSET_INFO_OTH"
order: 15
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.68db66
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# A_ASSET_INFO_OTH

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset_Info_Oth`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) | PK | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `a_asset_id` | numeric(10,0) |  | yes | Asset |  |  |  |
| `a_asset_info_oth_id` | numeric(10,0) |  | yes | A_Asset_Info_Oth_ID |  |  |  |
| `a_user1` | character varying(3) |  |  | A_User1 |  |  |  |
| `a_user10` | character varying(3) |  |  | A_User10 |  |  |  |
| `a_user11` | character varying(10) |  |  | A_User11 |  |  |  |
| `a_user12` | character varying(10) |  |  | A_User12 |  |  |  |
| `a_user13` | character varying(10) |  |  | A_User13 |  |  |  |
| `a_user14` | character varying(10) |  |  | A_User14 |  |  |  |
| `a_user15` | character varying(10) |  |  | A_User15 |  |  |  |
| `a_user2` | character varying(3) |  |  | A_User2 |  |  |  |
| `a_user3` | character varying(3) |  |  | A_User3 |  |  |  |
| `a_user4` | character varying(3) |  |  | A_User4 |  |  |  |
| `a_user5` | character varying(3) |  |  | A_User5 |  |  |  |
| `a_user6` | character varying(3) |  |  | A_User6 |  |  |  |
| `a_user7` | character varying(3) |  |  | A_User7 |  |  |  |
| `a_user8` | character varying(3) |  |  | A_User8 |  |  |  |
| `a_user9` | character varying(3) |  |  | A_User9 |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `text` | character varying(510) |  |  | Description |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `a_asset_info_oth_uu` | character varying(36) |  |  | A_Asset_Info_Oth_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.a_asset_info_oth.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
