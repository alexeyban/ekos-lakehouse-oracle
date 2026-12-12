---
title: "AD_SYSTEM"
order: 176
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.74629c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_SYSTEM

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_System`, access level 4 - System.

## Columns

43 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `ad_system_id` | System | numeric(10,0) | yes |  | System Definition |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity |
| `username` | User Name | character varying(60) | yes |  | User Name |
| `info` | Info | character varying(255) |  |  | Information |
| `version` | Version | character varying(20) |  |  | Version of the table definition |
| `releaseno` | Release No | character varying(10) |  |  | Internal Release Number |
| `supportunits` | Internal Users | numeric(10,0) |  |  | Number of Internal Users for iDempiere Support |
| `password` |  | character varying(20) |  |  | ⚠️ may hold personal data (credential) |
| `replicationtype` | Replication Type | character(1) | yes | `B` Broadcast, `L` Local, `M` Merge, [1 more](#codes) | Type of Data Replication; default `'L'::bpchar` |
| `idrangestart` | ID Range Start | numeric |  |  | Start of the ID Range used |
| `idrangeend` | ID Range End | numeric |  |  | End if the ID Range used |
| `ldaphost` | LDAP URL | character varying(60) |  |  | Connection String to LDAP server starting with ldap:// |
| `customprefix` | Custom Prefix | character varying(60) |  |  | Prefix for Custom entities |
| `isjustmigrated` | Just Migrated | character(1) |  | `Y` yes, `N` no | Value set by Migration for post-Migration tasks.; default `'N'::bpchar` |
| `dbinstance` | Database Name | character varying(60) |  |  | Database Name |
| `dbaddress` | DB Address | character varying(255) |  |  | JDBC URL of the database server; ⚠️ may hold personal data (postal address) |
| `noprocessors` | Processors | numeric(10,0) |  |  | Number of Database Processors |
| `summary` | Summary | character varying(255) |  |  | Textual summary of this request |
| `encryptionkey` | Encryption Class | character varying(255) |  |  | Encryption Class used for securing data content |
| `ldapdomain` | LDAP Domain | character varying(255) |  |  | Directory service domain name - e.g. idempiere.org |
| `isautoerrorreport` | Error Reporting | character(1) | yes | `Y` yes, `N` no | Automatically report Errors; default `'Y'::bpchar` |
| `record_id` | Record ID | numeric(10,0) |  |  | Direct internal record ID |
| `supportexpdate` | Support Expires | timestamp without time zone |  |  | Date when the iDempiere support expires |
| `processing` | Process Now | character(1) |  | `Y` yes, `N` no | Process Now |
| `supportemail` | Support EMail | character varying(60) |  |  | EMail address to send support information and updates to; ⚠️ may hold personal data (email) |
| `isallowstatistics` | Maintain Statistics | character(1) | yes | `Y` yes, `N` no | Maintain general statistics; default `'Y'::bpchar` |
| `statisticsinfo` | Statistics | character varying(60) |  |  | Information to help profiling the system for solving support issues |
| `profileinfo` | Profile | character varying(4000) |  |  | Information to help profiling the system for solving support issues |
| `oldname` | Old Name | character varying(60) |  |  | Old Name |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `systemstatus` | System Status | character(1) | yes | `E` Evaluation, `I` Implementation, `P` Production | Status of the system - Support priority depends on system status; default `'E'::bpchar` |
| `isfailonmissingmodelvalidator` | Fail on Missing Model Validator | character(1) | yes | `Y` yes, `N` no | Fail on Missing Model Validator; default `'Y'::bpchar` |
| `lastbuildinfo` | Last Build Info | character varying(255) |  |  | Last Build Info |
| `isfailonbuilddiffer` | Fail if Build Differ | character(1) | yes | `Y` yes, `N` no | Fail if Build Differ; default `'N'::bpchar` |
| `ad_system_uu` | AD_System_UU | character varying(36) |  |  | AD_System_UU; default `NULL::character varying` |
| `lastmigrationscriptapplied` | Last Migration Script Applied | character varying(255) |  |  | Register of the filename for the last migration script applied on this database; default `NULL::character varying` |

key is given for 2 of 43 rows only: `ad_system_id` (PK); `ad_client_id` (PK).

## Check constraints

| name | expression |
|---|---|
| `ad_system.ad_system_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_system.ad_system_isfailonbuilddiffer_check` | `isfailonbuilddiffer = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_system.ad_system_isfailonmissingmodelvalidator_check` | `isfailonmissingmodelvalidator = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_REGISTRATION](../../../source/data-model/ad/ad_registration.md) | ad_registration.ad_system_id, ad_client_id → ad_system.ad_system_id, ad_client_id | NO ACTION |

```mermaid
erDiagram
  AD_SYSTEM ||--o{ AD_REGISTRATION : ""
```

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `REPLICATIONTYPE` | `B` | Broadcast |
| `REPLICATIONTYPE` | `L` | Local |
| `REPLICATIONTYPE` | `M` | Merge |
| `REPLICATIONTYPE` | `R` | Reference |
| `SYSTEMSTATUS` | `E` | Evaluation |
| `SYSTEMSTATUS` | `I` | Implementation |
| `SYSTEMSTATUS` | `P` | Production |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 4 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| component | `org.adempiere.base.process` | read, update |
| routine | [register_migration_script](../../../source/logic/register_migration_script.md) | read, update |

## Schema history

73 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-05-11T10:56 | i9 | `modify_column` | ProfileInfo | IDEMPIERE-1575 |
| 2022-05-11T10:56 | i9 | `modify_column` | ProfileInfo | IDEMPIERE-1575 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | SUMMARY | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_12_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_8_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | LDAPHOST | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_20_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PROFILEINFO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | OLDNAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | LDAPDOMAIN | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.Info.nullable` | unexplained |
| `mandatory_but_nullable` | `columns.Version.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_system.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
