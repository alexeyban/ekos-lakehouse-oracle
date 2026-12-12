---
title: "AD_LDAPACCESS"
order: 80
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.5de084
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_LDAPACCESS

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_LdapAccess`, access level 7 - System - Client - Org.

## Columns

15 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_ldapaccess_id` | Ldap Access | numeric(10,0) | PK | yes |  | Ldap Access Log |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `ad_ldapprocessor_id` | Ldap Processor | numeric(10,0) | → [AD_LDAPPROCESSOR](../../../source/data-model/ad/ad_ldapprocessor.md) | yes |  | LDAP Server to authenticate and authorize external systems based on iDempiere |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact |
| `r_interestarea_id` | Interest Area | numeric(10,0) | → [R_INTERESTAREA](../../../source/data-model/r/r_interestarea.md) |  |  | Interest Area or Topic |
| `iserror` | Error | character(1) |  | yes | `Y` yes, `N` no | An Error occurred in the execution; default `'N'::bpchar` |
| `summary` | Summary | character varying(2000) |  |  |  | Textual summary of this request |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `ad_ldapaccess_uu` | AD_LdapAccess_UU | character varying(36) |  |  |  | AD_LdapAccess_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_ldapaccess.ad_ldapaccess_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_ldapaccess.ad_ldapaccess_iserror_check` | `iserror = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_LDAPPROCESSOR](../../../source/data-model/ad/ad_ldapprocessor.md) | ad_ldapaccess.ad_ldapprocessor_id → ad_ldapprocessor.ad_ldapprocessor_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_ldapaccess.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [R_INTERESTAREA](../../../source/data-model/r/r_interestarea.md) | ad_ldapaccess.r_interestarea_id → r_interestarea.r_interestarea_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_LDAPPROCESSOR ||--o{ AD_LDAPACCESS : ""
  AD_USER ||--o{ AD_LDAPACCESS : ""
  R_INTERESTAREA ||--o{ AD_LDAPACCESS : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

17 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | SUMMARY | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_ldapaccess.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
