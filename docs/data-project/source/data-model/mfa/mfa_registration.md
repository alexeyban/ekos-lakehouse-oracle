---
title: "MFA_REGISTRATION"
order: 3
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.4c54d1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# MFA_REGISTRATION

Area [MFA](../../../source/data-model/mfa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_MFA_Registration`, access level 6 - System - Client.

## Columns

24 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `mfa_registration_id` | MFA Registration | numeric(10,0) | PK | yes |  | MFA Registration |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `name` | Name | character varying(1000) |  |  |  | Alphanumeric identifier of the entity; default `NULL::character varying` |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint; default `NULL::character varying` |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `mfa_registration_uu` | MFA_Registration_UU | character varying(36) |  |  |  | MFA_Registration_UU; default `NULL::character varying` |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `mfa_method_id` | MFA Method | numeric(10,0) | → [MFA_METHOD](../../../source/data-model/mfa/mfa_method.md) | yes |  | Multi-factor Authentication Method |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes |  | User within the system - Internal or Business Partner Contact |
| `mfasecret` | MFA Secret | character varying(2000) |  |  |  | Multi-factor Authentication Secret; ⚠️ may hold personal data (credential); default `NULL::character varying` |
| `isvalid` | Valid | character(1) |  | yes | `Y` yes, `N` no | Element is valid; default `'N'::bpchar` |
| `mfavalidatedat` | Validated at | timestamp without time zone |  |  |  | Validated at |
| `mfaunregisteredat` | Unregistered at | timestamp without time zone |  |  |  | Unregistered at |
| `isusermfapreferred` | Preferred | character(1) |  | yes | `Y` yes, `N` no | Preferred; default `'N'::bpchar` |
| `expiration` | Expire On | timestamp without time zone |  |  |  | Expire On |
| `parametervalue` | Parameter Value | character varying(2000) |  |  |  | Parameter Value; default `NULL::character varying` |
| `mfalastsecret` | Last MFA Secret | character varying(2000) |  |  |  | Last MFA Secret; ⚠️ may hold personal data (credential); default `NULL::character varying` |
| `lastsuccess` | Last Success | timestamp without time zone |  |  |  | Last Success |
| `lastfailure` | Last Failure | timestamp without time zone |  |  |  | Last Failure |
| `failedlogincount` | Failed Login Count | numeric(10,0) |  |  |  | Failed Login Count; default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `mfa_registration.mfa_registration_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `mfa_registration.mfa_registration_isusermfapreferred_check` | `isusermfapreferred = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `mfa_registration.mfa_registration_isvalid_check` | `isvalid = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | mfa_registration.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [MFA_METHOD](../../../source/data-model/mfa/mfa_method.md) | mfa_registration.MFA_Method_ID → mfa_method.mfa_method_id |  |
| [MFA_METHOD](../../../source/data-model/mfa/mfa_method.md) | mfa_registration.mfa_method_id → mfa_method.mfa_method_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_USER ||--o{ MFA_REGISTRATION : ""
  MFA_METHOD ||--o{ MFA_REGISTRATION : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |

## Schema history

54 change(s); the latest:

release: i8.2 (all 15 rows).

tickets: IDEMPIERE-4782 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2021-06-07T22:01 | `add_column` | MFALastSecret |
| 2021-06-07T22:01 | `add_column` | MFALastSecret |
| 2021-06-07T22:01 | `add_column` | LastFailure |
| 2021-06-07T22:01 | `add_column` | LastSuccess |
| 2021-06-07T22:01 | `add_column` | FailedLoginCount |
| 2021-06-07T22:01 | `add_column` | LastSuccess |
| 2021-06-07T22:01 | `add_column` | LastFailure |
| 2021-06-07T22:01 | `add_column` | FailedLoginCount |
| 2021-05-30T14:48 | `add_column` | Updated |
| 2021-05-30T14:48 | `add_column` | IsUserMFAPreferred |
| 2021-05-30T14:48 | `create_table` |  |
| 2021-05-30T14:48 | `add_column` | CreatedBy |
| 2021-05-30T14:48 | `add_column` | AD_User_ID |
| 2021-05-30T14:48 | `add_column` | Name |
| 2021-05-30T14:48 | `add_column` | MFAValidatedAt |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.mfa_registration.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
