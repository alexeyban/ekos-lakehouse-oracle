---
title: "AD_SYSTEM"
order: 176
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.226e60
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_SYSTEM

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_System`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_system_id` | numeric(10,0) | PK | yes | System |  |  |  |
| `ad_client_id` | numeric(10,0) | PK | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `username` | character varying(60) |  | yes | User Name |  |  |  |
| `info` | character varying(255) |  |  | Info |  |  |  |
| `version` | character varying(20) |  |  | Version |  |  |  |
| `releaseno` | character varying(10) |  |  | Release No |  |  |  |
| `supportunits` | numeric(10,0) |  |  | Internal Users |  |  |  |
| `password` | character varying(20) |  |  |  |  |  |  |
| `replicationtype` | character(1) |  | yes | Replication Type |  |  |  |
| `idrangestart` | numeric |  |  | ID Range Start |  |  |  |
| `idrangeend` | numeric |  |  | ID Range End |  |  |  |
| `ldaphost` | character varying(60) |  |  | LDAP URL |  |  |  |
| `customprefix` | character varying(60) |  |  | Custom Prefix |  |  |  |
| `isjustmigrated` | character(1) |  |  | Just Migrated |  |  |  |
| `dbinstance` | character varying(60) |  |  | Database Name |  |  |  |
| `dbaddress` | character varying(255) |  |  | DB Address |  |  |  |
| `noprocessors` | numeric(10,0) |  |  | Processors |  |  |  |
| `summary` | character varying(255) |  |  | Summary |  |  |  |
| `encryptionkey` | character varying(255) |  |  | Encryption Class |  |  |  |
| `ldapdomain` | character varying(255) |  |  | LDAP Domain |  |  |  |
| `isautoerrorreport` | character(1) |  | yes | Error Reporting |  |  |  |
| `record_id` | numeric(10,0) |  |  | Record ID |  |  |  |
| `supportexpdate` | timestamp without time zone |  |  | Support Expires |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `supportemail` | character varying(60) |  |  | Support EMail |  |  |  |
| `isallowstatistics` | character(1) |  | yes | Maintain Statistics |  |  |  |
| `statisticsinfo` | character varying(60) |  |  | Statistics |  |  |  |
| `profileinfo` | character varying(4000) |  |  | Profile |  |  |  |
| `oldname` | character varying(60) |  |  | Old Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `systemstatus` | character(1) |  | yes | System Status |  |  |  |
| `isfailonmissingmodelvalidator` | character(1) |  | yes | Fail on Missing Model Validator |  |  |  |
| `lastbuildinfo` | character varying(255) |  |  | Last Build Info |  |  |  |
| `isfailonbuilddiffer` | character(1) |  | yes | Fail if Build Differ |  |  |  |
| `ad_system_uu` | character varying(36) |  |  | AD_System_UU |  |  |  |
| `lastmigrationscriptapplied` | character varying(255) |  |  | Last Migration Script Applied |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 4 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| component | `org.adempiere.base.process` | read, update |  |  |
| routine | [register_migration_script](../../../source/logic/register_migration_script.md) | read, update |  |  |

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

## Notes

<!-- ekos:manual id="table.ad_system.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
