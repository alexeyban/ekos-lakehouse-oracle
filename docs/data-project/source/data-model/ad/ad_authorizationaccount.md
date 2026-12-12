---
title: "AD_AUTHORIZATIONACCOUNT"
order: 15
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.61d79a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_AUTHORIZATIONACCOUNT

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_AuthorizationAccount`, access level 6 - System - Client.

## Columns

22 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_authorizationaccount_id` | Authorization Account | numeric(10,0) | PK | yes |  | Authorization Account |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint; default `NULL::character varying` |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `ad_authorizationaccount_uu` | AD_AuthorizationAccount_UU | character varying(36) |  |  |  | AD_AuthorizationAccount_UU; default `NULL::character varying` |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `email` | EMail Address | character varying(200) |  |  |  | Electronic Mail Address; ⚠️ may hold personal data (email); default `NULL::character varying` |
| `accesstoken` | Access Token | text |  |  |  | Access Token; ⚠️ may hold personal data (credential) |
| `refreshtoken` | Refresh Token | character varying(4000) |  |  |  | Refresh Token; ⚠️ may hold personal data (credential) |
| `expireinseconds` | Expire in Seconds | numeric |  |  |  | Expire in Seconds |
| `ad_authorizationscope` |  | character varying(10) |  |  |  | default `NULL::character varying` |
| `accesstokentimestamp` | Access Token Timestamp | timestamp without time zone |  |  |  | Access Token Timestamp; ⚠️ may hold personal data (credential) |
| `isauthorized` | Authorized | character(1) |  | yes | `Y` yes, `N` no | Authorized; default `'N'::bpchar` |
| `ad_authorizationcredential_id` | Authorization Credential | numeric(10,0) | → [AD_AUTHORIZATIONCREDENTIAL](../../../source/data-model/ad/ad_authorizationcredential.md) |  |  | Authorization Credential; default `NULL::numeric` |
| `isaccessrevoked` | Access Revoked | character(1) |  | yes | `Y` yes, `N` no | Access Revoked; default `'N'::bpchar` |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact; default `NULL::numeric` |
| `ad_authorizationscopes` | Authorization Scopes | character varying(255) |  |  | `Calendar` Calendar, `Document` Document, `EMail` EMail, [2 more](#codes) | Authorization Scopes; default `NULL::character varying` |
| `preferred_username` | Preferred User Name | character varying(1000) |  |  |  | Preferred User Name; default `NULL::character varying` |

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

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `AD_AUTHORIZATIONSCOPES` | `Calendar` | Calendar |
| `AD_AUTHORIZATIONSCOPES` | `Document` | Document |
| `AD_AUTHORIZATIONSCOPES` | `EMail` | EMail |
| `AD_AUTHORIZATIONSCOPES` | `Profile` | Profile |
| `AD_AUTHORIZATIONSCOPES` | `Storage` | Storage |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_authorizationaccount.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
