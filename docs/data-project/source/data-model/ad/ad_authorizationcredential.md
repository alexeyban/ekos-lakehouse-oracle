---
title: "AD_AUTHORIZATIONCREDENTIAL"
order: 16
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.5a4407
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_AUTHORIZATIONCREDENTIAL

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_AuthorizationCredential`, access level 6 - System - Client.

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_authorizationcredential_id` | Authorization Credential | numeric(10,0) | PK | yes |  | Authorization Credential |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint; default `NULL::character varying` |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `ad_authorizationcredential_uu` | AD_AuthorizationCredential_UU | character varying(36) |  |  |  | AD_AuthorizationCredential_UU; default `NULL::character varying` |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `authorizationclientid` | Authorization client-id | character varying(2000) |  | yes |  | Authorization client-id; default `NULL::character varying` |
| `authorizationclientsecret` | Authorization client-secret | character varying(2000) |  | yes |  | Authorization client-secret; ⚠️ may hold personal data (credential); default `NULL::character varying` |
| `authorizationredirecturl` | Authorization Redirect URL | character varying(2000) |  | yes |  | Authorization Redirect URL; default `NULL::character varying` |
| `ad_authorizationprovider_id` | Authorization Provider | numeric(10,0) | → [AD_AUTHORIZATIONPROVIDER](../../../source/data-model/ad/ad_authorizationprovider.md) | yes |  | Authorization Provider |
| `ad_authorizationscopelist` | Scope List | character varying(2000) |  | yes | `Calendar` Calendar, `Document` Document, `EMail` EMail, [2 more](#codes) | Scope List; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_authorizationcredential.ad_authorizationcredential_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_AUTHORIZATIONPROVIDER](../../../source/data-model/ad/ad_authorizationprovider.md) | ad_authorizationcredential.AD_AuthorizationProvider_ID → ad_authorizationprovider.ad_authorizationprovider_id |  |
| [AD_AUTHORIZATIONPROVIDER](../../../source/data-model/ad/ad_authorizationprovider.md) | ad_authorizationcredential.ad_authorizationprovider_id → ad_authorizationprovider.ad_authorizationprovider_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_AUTHORIZATIONACCOUNT](../../../source/data-model/ad/ad_authorizationaccount.md) | ad_authorizationaccount.AD_AuthorizationCredential_ID → ad_authorizationcredential.ad_authorizationcredential_id |  |
| [AD_AUTHORIZATIONACCOUNT](../../../source/data-model/ad/ad_authorizationaccount.md) | ad_authorizationaccount.ad_authorizationcredential_id → ad_authorizationcredential.ad_authorizationcredential_id | NO ACTION |

```mermaid
erDiagram
  AD_AUTHORIZATIONCREDENTIAL ||--o{ AD_AUTHORIZATIONACCOUNT : ""
  AD_AUTHORIZATIONPROVIDER ||--o{ AD_AUTHORIZATIONCREDENTIAL : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `AD_AUTHORIZATIONSCOPELIST` | `Calendar` | Calendar |
| `AD_AUTHORIZATIONSCOPELIST` | `Document` | Document |
| `AD_AUTHORIZATIONSCOPELIST` | `EMail` | EMail |
| `AD_AUTHORIZATIONSCOPELIST` | `Profile` | Profile |
| `AD_AUTHORIZATIONSCOPELIST` | `Storage` | Storage |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

54 change(s); the latest:

release: i8.2 (all 15 rows).

tickets: IDEMPIERE-3101 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2021-02-24T18:58 | `add_column` | AD_Org_ID |
| 2021-02-24T18:58 | `add_column` | AD_AuthorizationScopeList |
| 2021-02-24T18:58 | `add_column` | AD_AuthorizationProvider_ID |
| 2021-02-24T18:58 | `add_column` | Updated |
| 2021-02-24T18:58 | `modify_column` | AuthorizationRedirectURL |
| 2021-02-24T18:58 | `add_constraint` |  |
| 2021-02-24T18:58 | `add_constraint` |  |
| 2021-02-24T18:58 | `add_column` | CreatedBy |
| 2021-02-24T18:58 | `add_constraint` |  |
| 2021-02-24T18:58 | `add_column` | IsActive |
| 2021-02-24T18:58 | `add_column` | Name |
| 2021-02-24T18:58 | `add_column` | AD_AuthorizationCredential_UU |
| 2021-02-24T18:58 | `create_table` |  |
| 2021-02-24T18:58 | `add_column` | AuthorizationRedirectURL |
| 2021-02-24T18:58 | `add_column` | AuthorizationClientId |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_authorizationcredential.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
