---
title: "AD_PACKAGE_IMP_INST"
order: 101
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.0c3400
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_PACKAGE_IMP_INST

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Package_Imp_Inst`, access level 6 - System - Client.

## Columns

23 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `ad_package_imp_inst_id` | Package Imp. Inst | numeric(10,0) | yes |  | Package Imp. Inst. |
| `ad_client_id` | Tenant | numeric(10,0) |  |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  |  | User who created this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  |  | User who updated this records |
| `name` | Name | character varying(240) |  |  | Alphanumeric identifier of the entity |
| `pk_status` | Package Status | character varying(44) |  |  | Package Status |
| `releaseno` | Release No | character varying(40) |  |  | Internal Release Number |
| `pk_version` | Package Version | character varying(40) |  |  | Package Version |
| `version` | Version | character varying(40) |  |  | Version of the table definition |
| `description` | Description | character varying(2000) |  |  | Optional short description of the record |
| `email` | EMail Address | character varying(120) |  |  | Electronic Mail Address; ⚠️ may hold personal data (email) |
| `processed` | Processed | character(1) |  | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `processing` | Process Now | character(1) |  | `Y` yes, `N` no | Process Now; default `'N'::bpchar` |
| `creator` | Creator | character varying(120) |  |  | Creator |
| `creatorcontact` | Creator Contact | character varying(510) |  |  | Creator Contact |
| `createddate` | Created Date | character varying(50) |  |  | Created Date |
| `updateddate` | Updated Date | character varying(50) |  |  | Updated Date |
| `uninstall` | Uninstall | character(1) |  | `Y` yes, `N` no | Uninstall |
| `ad_package_imp_inst_uu` | AD_Package_Imp_Inst_UU | character varying(36) |  |  | AD_Package_Imp_Inst_UU; default `NULL::character varying` |

key is given for 1 of 23 rows only: `ad_package_imp_inst_id` (PK).

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

_None._

## How it changes

- updates: **raw_sql_sets_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.pipo` | read, update |  |  |

## Schema history

46 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_12_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_8_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_10_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_PACKAGE_IMP_INST_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_11_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | UPDATEDDATE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_8_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CREATEDDATE | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_package_imp_inst.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
