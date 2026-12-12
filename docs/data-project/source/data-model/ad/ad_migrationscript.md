---
title: "AD_MIGRATIONSCRIPT"
order: 87
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.ba8934
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_MIGRATIONSCRIPT

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_MigrationScript`, access level 4 - System.

## Columns

21 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_migrationscript_id` | Migration Script | numeric(10,0) | yes |  | Table to check whether the migration script has been applied |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `description` | Description | character varying(2000) |  |  | Optional short description of the record |
| `developername` | Developer Name | character varying(60) |  |  | Developer Name |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity |
| `projectname` | Project | character varying(60) | yes |  | Name of the Project |
| `reference` | Reference | character varying(2000) |  |  | Reference for this record |
| `releaseno` | Release No | character varying(10) | yes |  | Internal Release Number |
| `scriptroll` | Roll the Script | character(1) |  |  | Roll the Script |
| `status` | Status | character(2) | yes | `CO` Completed, `ER` Error, `IP` In Progress | Status of the currently running check |
| `url` | URL | character varying(2000) |  |  | Full URL address - e.g. http://www.idempiere.org |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `isapply` | Apply Script | character(1) | yes | `Y` yes, `N` no | Apply Script |
| `filename` | File Name | character varying(500) | yes |  | Name of the local file or URL |
| `script` | Script | bytea |  |  | Dynamic Java Language Script to calculate result |
| `ad_migrationscript_uu` | AD_MigrationScript_UU | character varying(36) |  |  | AD_MigrationScript_UU; default `NULL::character varying` |

key is given for 1 of 21 rows only: `ad_migrationscript_id` (PK).

## Check constraints

| name | expression |
|---|---|
| `ad_migrationscript.ad_migrationscript_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_migrationscript.ad_migrationscript_isapply_check` | `isapply = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

_None._

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `STATUS` | `CO` | Completed |
| `STATUS` | `ER` | Error |
| `STATUS` | `IP` | In Progress |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_app**
- change log: **unknown**
- evidence: 5 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base.process` | read, insert, update, delete |  |  |
| routine | [register_migration_script](../../../source/logic/register_migration_script.md) | read, insert, update |  |  |

## Schema history

31 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | FILENAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | RELEASENO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | FILENAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | URL | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | FILENAME | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_migrationscript.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
