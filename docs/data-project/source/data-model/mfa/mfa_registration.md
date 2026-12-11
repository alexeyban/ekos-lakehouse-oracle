---
title: "MFA_REGISTRATION"
order: 3
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a1444d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# MFA_REGISTRATION

Area [MFA](../../../source/data-model/mfa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_MFA_Registration`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `mfa_registration_id` | numeric(10,0) | PK | yes | MFA Registration |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `name` | character varying(1000) |  |  | Name |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `mfa_registration_uu` | character varying(36) |  |  | MFA_Registration_UU |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `mfa_method_id` | numeric(10,0) |  | yes | MFA Method | [MFA_METHOD](../../../source/data-model/mfa/mfa_method.md) |  |  |
| `ad_user_id` | numeric(10,0) |  | yes | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `mfasecret` | character varying(2000) |  |  | MFA Secret |  |  |  |
| `isvalid` | character(1) |  | yes | Valid |  |  |  |
| `mfavalidatedat` | timestamp without time zone |  |  | Validated at |  |  |  |
| `mfaunregisteredat` | timestamp without time zone |  |  | Unregistered at |  |  |  |
| `isusermfapreferred` | character(1) |  | yes | Preferred |  |  |  |
| `expiration` | timestamp without time zone |  |  | Expire On |  |  |  |
| `parametervalue` | character varying(2000) |  |  | Parameter Value |  |  |  |
| `mfalastsecret` | character varying(2000) |  |  | Last MFA Secret |  |  |  |
| `lastsuccess` | timestamp without time zone |  |  | Last Success |  |  |  |
| `lastfailure` | timestamp without time zone |  |  | Last Failure |  |  |  |
| `failedlogincount` | numeric(10,0) |  |  | Failed Login Count |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2021-06-07T22:01 | i8.2 | `add_column` | MFALastSecret | IDEMPIERE-4782 |
| 2021-06-07T22:01 | i8.2 | `add_column` | MFALastSecret | IDEMPIERE-4782 |
| 2021-06-07T22:01 | i8.2 | `add_column` | LastFailure | IDEMPIERE-4782 |
| 2021-06-07T22:01 | i8.2 | `add_column` | LastSuccess | IDEMPIERE-4782 |
| 2021-06-07T22:01 | i8.2 | `add_column` | FailedLoginCount | IDEMPIERE-4782 |
| 2021-06-07T22:01 | i8.2 | `add_column` | LastSuccess | IDEMPIERE-4782 |
| 2021-06-07T22:01 | i8.2 | `add_column` | LastFailure | IDEMPIERE-4782 |
| 2021-06-07T22:01 | i8.2 | `add_column` | FailedLoginCount | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `add_column` | Updated | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `add_column` | IsUserMFAPreferred | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `create_table` |  | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `add_column` | CreatedBy | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `add_column` | AD_User_ID | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `add_column` | Name | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `add_column` | MFAValidatedAt | IDEMPIERE-4782 |

## Notes

<!-- ekos:manual id="table.mfa_registration.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
