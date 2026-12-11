---
title: "AD_AUTHORIZATIONACCOUNT"
order: 15
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.68aefc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_AUTHORIZATIONACCOUNT

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_AuthorizationAccount`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_authorizationaccount_id` | numeric(10,0) | PK | yes | Authorization Account |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `ad_authorizationaccount_uu` | character varying(36) |  |  | AD_AuthorizationAccount_UU |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `email` | character varying(200) |  |  | EMail Address |  |  |  |
| `accesstoken` | text |  |  | Access Token |  |  |  |
| `refreshtoken` | character varying(4000) |  |  | Refresh Token |  |  |  |
| `expireinseconds` | numeric |  |  | Expire in Seconds |  |  |  |
| `ad_authorizationscope` | character varying(10) |  |  |  |  |  |  |
| `accesstokentimestamp` | timestamp without time zone |  |  | Access Token Timestamp |  |  |  |
| `isauthorized` | character(1) |  | yes | Authorized |  |  |  |
| `ad_authorizationcredential_id` | numeric(10,0) |  |  | Authorization Credential | [AD_AUTHORIZATIONCREDENTIAL](../../../source/data-model/ad/ad_authorizationcredential.md) |  |  |
| `isaccessrevoked` | character(1) |  | yes | Access Revoked |  |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `ad_authorizationscopes` | character varying(255) |  |  | Authorization Scopes |  |  |  |
| `preferred_username` | character varying(1000) |  |  | Preferred User Name |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_authorizationaccount.ad_authorizationaccount_isaccessrevoked_check` | `isaccessrevoked = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_authorizationaccount.ad_authorizationaccount_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_authorizationaccount.ad_authorizationaccount_isauthorized_check` | `isauthorized = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_AUTHORIZATIONCREDENTIAL](../../../source/data-model/ad/ad_authorizationcredential.md) | ad_authorizationaccount.AD_AuthorizationCredential_ID → ad_authorizationcredential.ad_authorizationcredential_id |  |
| [AD_AUTHORIZATIONCREDENTIAL](../../../source/data-model/ad/ad_authorizationcredential.md) | ad_authorizationaccount.ad_authorizationcredential_id → ad_authorizationcredential.ad_authorizationcredential_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_authorizationaccount.ad_user_id → ad_user.ad_user_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_SCHEDULERRECIPIENT](../../../source/data-model/ad/ad_schedulerrecipient.md) | ad_schedulerrecipient.ad_authorizationaccount_id → ad_authorizationaccount.ad_authorizationaccount_id | NO ACTION |

```mermaid
erDiagram
  AD_AUTHORIZATIONACCOUNT ||--o{ AD_SCHEDULERRECIPIENT : ""
  AD_AUTHORIZATIONCREDENTIAL ||--o{ AD_AUTHORIZATIONACCOUNT : ""
  AD_USER ||--o{ AD_AUTHORIZATIONACCOUNT : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |

## Schema history

59 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2022-09-06T18:39 | i9 | `add_column` | Preferred_UserName | IDEMPIERE-5354 |
| 2022-09-06T18:39 | i9 | `add_column` | Preferred_UserName | IDEMPIERE-5354 |
| 2022-01-30T23:36 | i9 | `add_column` | Tmp_AccessToken | IDEMPIERE-5168 |
| 2022-01-30T23:36 | i9 | `modify_column` | AccessToken | IDEMPIERE-5168 |
| 2022-01-30T23:36 | i9 | `drop_column` | AccessToken | IDEMPIERE-5168 |
| 2022-01-30T23:36 | i9 | `modify_column` | AccessToken | IDEMPIERE-5168 |
| 2022-01-30T23:36 | i9 | `rename_column` | Tmp_AccessToken | IDEMPIERE-5168 |
| 2021-05-09T10:48 | i8.2z | `add_column` | AD_AuthorizationScopes | IDEMPIERE-4771 |
| 2021-05-09T10:48 | i8.2z | `add_column` | AD_AuthorizationScopes | IDEMPIERE-4771 |
| 2021-02-24T18:58 | i8.2 | `add_column` | ExpireInSeconds | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `add_column` | IsActive | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `modify_column` | RefreshToken | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `add_column` | IsActive | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `add_column` | AD_Org_ID | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `add_constraint` |  | IDEMPIERE-3101 |

## Notes

<!-- ekos:manual id="table.ad_authorizationaccount.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
