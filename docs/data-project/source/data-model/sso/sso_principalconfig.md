---
title: "SSO_PRINCIPALCONFIG"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.57ea20
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# SSO_PRINCIPALCONFIG

Area [SSO](../../../source/data-model/sso/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_SSO_PrincipalConfig`, access level 6 - System - Client.

## Columns

20 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | values | notes |
|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | Tenant for this installation.; default `NULL::numeric` |
| `ad_org_id` | Organization | numeric(10,0) |  | Organizational entity within tenant; default `NULL::numeric` |
| `created` | Created | timestamp without time zone |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | User who created this records; default `NULL::numeric` |
| `isactive` | Active | character(1) | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `name` | Name | character varying(60) |  | Alphanumeric identifier of the entity; default `NULL::character varying` |
| `sso_applicationclientid` | Application Client ID | character varying(100) |  | SSO Application Client ID |
| `sso_applicationlogouturl` | Application Logout URL | character varying(1000) |  | SSO Application Logout URL |
| `sso_applicationredirecturis` | Application Redirect URIs | character varying(1000) |  | SSO Application Redirect URIs |
| `sso_applicationsecretkey` | Application Secret Key | character varying(100) |  | SSO Application Secret Key; ⚠️ may hold personal data (credential) |
| `sso_authorizationtenantid` | Tenant ID | character varying(100) |  | SSO Tenant ID |
| `sso_principalconfig_id` | SSO Configuration | numeric(10,0) |  | SSO Configuration; default `NULL::numeric` |
| `sso_principalconfig_uu` | SSO Configuration UU | character varying(36) |  | SSO Configuration UU; default `NULL::character varying` |
| `updated` | Updated | timestamp without time zone |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | User who updated this records; default `NULL::numeric` |
| `isdefault` | Default | character(1) | `Y` yes, `N` no | Default value; default `'N'::bpchar` |
| `sso_provider` | SSO Provider | character varying(22) | `OIDC` OpenID Connect | Single Sign-On (SSO) Providers ( Microsoft Azure , Google, Jump Cloud etc..) |
| `sso_applicationdiscoveryuri` | Application Discovery URI | character varying(4000) |  | SSO Application Discovery URI; default `NULL::character varying` |
| `sso_idempmonitorredirecturis` | iDempiere Monitor Redirect URIs | character varying(1000) |  | iDempiere Monitor Redirect URIs; default `NULL::character varying` |
| `sso_osgiredirecturis` | Felix Web Console Redirect URIs | character varying(1000) |  | Apache Felix Web Console Bundles Redirect URIs; default `NULL::character varying` |

key is given for 1 of 20 rows only: `sso_principalconfig_id` (PK).

required is given for 2 of 20 rows only: `sso_principalconfig_id` (yes); `sso_provider` (yes).

## Check constraints

| name | expression |
|---|---|
| `sso_principalconfig.sso_principalconfig_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `sso_principalconfig.sso_principalconfig_isdefault_check` | `isdefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

_None._

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `SSO_PROVIDER` | `OIDC` | OpenID Connect |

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

20 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-11-27T17:10 | iD12 | `add_column` | SSO_LoginButtonImage_ID | IDEMPIERE-6304 |
| 2024-11-27T17:10 | iD12 | `add_column` | SSO_LoginButtonImage_ID | IDEMPIERE-6304 |
| 2024-11-27T17:10 | iD12 | `add_constraint` |  | IDEMPIERE-6304 |
| 2024-11-27T17:10 | iD12 | `add_constraint` |  | IDEMPIERE-6304 |
| 2023-12-22T12:38 | iD11 | `drop_constraint` |  | IDEMPIERE-5346 |
| 2023-12-22T12:38 | iD11 | `add_constraint` |  | IDEMPIERE-5346 |
| 2023-12-22T12:38 | iD11 | `add_constraint` |  | IDEMPIERE-5346 |
| 2023-12-22T12:38 | iD11 | `drop_constraint` |  | IDEMPIERE-5346 |
| 2023-07-27T16:40 | iD11 | `drop_column` | SSO_ApplicationDomain | IDEMPIERE-5346 |
| 2023-07-27T16:40 | iD11 | `drop_column` | SSO_ApplicationDomain | IDEMPIERE-5346 |
| 2023-07-11T16:56 | iD11 | `rename_column` | SSO_PrincipleConfig_UU | IDEMPIERE-5346 |
| 2023-07-11T16:56 | iD11 | `rename_constraint` |  | IDEMPIERE-5346 |
| 2023-07-11T16:56 | iD11 | `rename_constraint` |  | IDEMPIERE-5346 |
| 2023-07-11T16:56 | iD11 | `rename_constraint` |  | IDEMPIERE-5346 |
| 2023-07-11T16:56 | iD11 | `rename_column` | SSO_PrincipleConfig_UU | IDEMPIERE-5346 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.SSO_LoginButtonImage_ID` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.sso_principalconfig.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
