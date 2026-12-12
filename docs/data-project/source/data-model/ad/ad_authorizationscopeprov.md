---
title: "AD_AUTHORIZATIONSCOPEPROV"
order: 18
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.dfbc60
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_AUTHORIZATIONSCOPEPROV

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_AuthorizationScopeProv`, access level 6 - System - Client.

## Columns

12 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_authorizationscopeprov_id` | Authorization Scope Provider | numeric(10,0) | PK | yes |  | Authorization Scope Provider |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `ad_authorizationscopeprov_uu` | AD_AuthorizationScopeProv_UU | character varying(36) |  |  |  | AD_AuthorizationScopeProv_UU; default `NULL::character varying` |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `ad_authorizationprovider_id` | Authorization Provider | numeric(10,0) | → [AD_AUTHORIZATIONPROVIDER](../../../source/data-model/ad/ad_authorizationprovider.md) |  |  | Authorization Provider; default `NULL::numeric` |
| `ad_authorizationscope` | Authorization Scope | character varying(10) |  | yes | `Calendar` Calendar, `Document` Document, `EMail` EMail, [2 more](#codes) | Authorization Scope; default `NULL::character varying` |
| `scopeurl` | Scope URL | character varying(2000) |  | yes |  | Scope URL; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_authorizationscopeprov.ad_authorizationscopeprov_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_AUTHORIZATIONPROVIDER](../../../source/data-model/ad/ad_authorizationprovider.md) | ad_authorizationscopeprov.AD_AuthorizationProvider_ID → ad_authorizationprovider.ad_authorizationprovider_id |  |
| [AD_AUTHORIZATIONPROVIDER](../../../source/data-model/ad/ad_authorizationprovider.md) | ad_authorizationscopeprov.ad_authorizationprovider_id → ad_authorizationprovider.ad_authorizationprovider_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_AUTHORIZATIONPROVIDER ||--o{ AD_AUTHORIZATIONSCOPEPROV : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `AD_AUTHORIZATIONSCOPE` | `Calendar` | Calendar |
| `AD_AUTHORIZATIONSCOPE` | `Document` | Document |
| `AD_AUTHORIZATIONSCOPE` | `EMail` | EMail |
| `AD_AUTHORIZATIONSCOPE` | `Profile` | Profile |
| `AD_AUTHORIZATIONSCOPE` | `Storage` | Storage |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

38 change(s); the latest:

release: i8.2 (all 15 rows).

tickets: IDEMPIERE-3101 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2021-02-24T18:58 | `add_column` | CreatedBy |
| 2021-02-24T18:58 | `create_table` |  |
| 2021-02-24T18:58 | `create_index` |  |
| 2021-02-24T18:58 | `add_column` | AD_Org_ID |
| 2021-02-24T18:58 | `add_constraint` |  |
| 2021-02-24T18:58 | `add_column` | AD_AuthorizationScope |
| 2021-02-24T18:58 | `add_column` | UpdatedBy |
| 2021-02-24T18:58 | `add_column` | Created |
| 2021-02-24T18:58 | `create_index` |  |
| 2021-02-24T18:58 | `add_column` | AD_Client_ID |
| 2021-02-24T18:58 | `add_column` | AD_Org_ID |
| 2021-02-24T18:58 | `add_column` | Updated |
| 2021-02-24T18:58 | `modify_column` | AD_AuthorizationScope |
| 2021-02-24T18:58 | `add_column` | UpdatedBy |
| 2021-02-24T18:58 | `add_column` | ScopeURL |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_authorizationscopeprov.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
