---
title: "AD_AUTHORIZATIONPROVIDER"
order: 17
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.2685df
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_AUTHORIZATIONPROVIDER

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_AuthorizationProvider`, access level 6 - System - Client.

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `ad_authorizationprovider_id` | Authorization Provider | numeric(10,0) | yes |  | Authorization Provider |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `description` | Description | character varying(255) |  |  | Optional short description of the record; default `NULL::character varying` |
| `help` | Comment/Help | character varying(2000) |  |  | Comment or Hint; default `NULL::character varying` |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `ad_authorizationprovider_uu` | AD_AuthorizationProvider_UU | character varying(36) |  |  | AD_AuthorizationProvider_UU; default `NULL::character varying` |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `authorizationendpoint` | Authorization Endpoint | character varying(2000) | yes |  | Authorization Endpoint; default `NULL::character varying` |
| `tokenendpoint` | Token Endpoint | character varying(2000) | yes |  | Token Endpoint; ⚠️ may hold personal data (credential); default `NULL::character varying` |
| `revokeendpoint` | Revoke Endpoint | character varying(2000) |  |  | Revoke Endpoint; default `NULL::character varying` |
| `ad_authorizationtype` | Authorization Type | character varying(10) | yes | `OAuth2` OAuth2, `SAML` SAML (not implemented yet) | Authorization Type |

key is given for 1 of 16 rows only: `ad_authorizationprovider_id` (PK).

## Check constraints

| name | expression |
|---|---|
| `ad_authorizationprovider.ad_authorizationprovider_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_AUTHORIZATIONCREDENTIAL](../../../source/data-model/ad/ad_authorizationcredential.md) | ad_authorizationcredential.AD_AuthorizationProvider_ID → ad_authorizationprovider.ad_authorizationprovider_id |  |
| [AD_AUTHORIZATIONCREDENTIAL](../../../source/data-model/ad/ad_authorizationcredential.md) | ad_authorizationcredential.ad_authorizationprovider_id → ad_authorizationprovider.ad_authorizationprovider_id | NO ACTION |
| [AD_AUTHORIZATIONSCOPEPROV](../../../source/data-model/ad/ad_authorizationscopeprov.md) | ad_authorizationscopeprov.AD_AuthorizationProvider_ID → ad_authorizationprovider.ad_authorizationprovider_id |  |
| [AD_AUTHORIZATIONSCOPEPROV](../../../source/data-model/ad/ad_authorizationscopeprov.md) | ad_authorizationscopeprov.ad_authorizationprovider_id → ad_authorizationprovider.ad_authorizationprovider_id | NO ACTION |

```mermaid
erDiagram
  AD_AUTHORIZATIONPROVIDER ||--o{ AD_AUTHORIZATIONCREDENTIAL : ""
  AD_AUTHORIZATIONPROVIDER ||--o{ AD_AUTHORIZATIONSCOPEPROV : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `AD_AUTHORIZATIONTYPE` | `OAuth2` | OAuth2 |
| `AD_AUTHORIZATIONTYPE` | `SAML` | SAML (not implemented yet) |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

44 change(s); the latest:

release: i8.2 (all 15 rows).

tickets: IDEMPIERE-3101 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2021-02-24T18:58 | `add_column` | AD_AuthorizationType |
| 2021-02-24T18:58 | `add_column` | Created |
| 2021-02-24T18:58 | `add_column` | AD_Org_ID |
| 2021-02-24T18:58 | `add_column` | AD_Org_ID |
| 2021-02-24T18:58 | `modify_column` | TokenEndpoint |
| 2021-02-24T18:58 | `add_column` | AD_AuthorizationType |
| 2021-02-24T18:58 | `add_column` | Description |
| 2021-02-24T18:58 | `add_column` | UpdatedBy |
| 2021-02-24T18:58 | `add_column` | Created |
| 2021-02-24T18:58 | `modify_column` | AuthorizationEndpoint |
| 2021-02-24T18:58 | `modify_column` | TokenEndpoint |
| 2021-02-24T18:58 | `add_column` | CreatedBy |
| 2021-02-24T18:58 | `create_table` |  |
| 2021-02-24T18:58 | `modify_column` | AuthorizationEndpoint |
| 2021-02-24T18:58 | `create_table` |  |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_authorizationprovider.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
