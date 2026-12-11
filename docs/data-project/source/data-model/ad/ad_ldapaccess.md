---
title: "AD_LDAPACCESS"
order: 80
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e9dfb5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_LDAPACCESS

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_LdapAccess`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_ldapaccess_id` | numeric(10,0) | PK | yes | Ldap Access |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_ldapprocessor_id` | numeric(10,0) |  | yes | Ldap Processor | [AD_LDAPPROCESSOR](../../../source/data-model/ad/ad_ldapprocessor.md) |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `r_interestarea_id` | numeric(10,0) |  |  | Interest Area | [R_INTERESTAREA](../../../source/data-model/r/r_interestarea.md) |  |  |
| `iserror` | character(1) |  | yes | Error |  |  |  |
| `summary` | character varying(2000) |  |  | Summary |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `ad_ldapaccess_uu` | character varying(36) |  |  | AD_LdapAccess_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.ad_ldapaccess.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
