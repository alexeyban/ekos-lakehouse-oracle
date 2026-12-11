---
title: "SSO_PRINCIPALCONFIG"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.41d21d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# SSO_PRINCIPALCONFIG

Area [SSO](../../../source/data-model/sso/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_SSO_PrincipalConfig`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  |  | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  |  | Organization |  |  |  |
| `created` | timestamp without time zone |  |  | Created |  |  |  |
| `createdby` | numeric(10,0) |  |  | Created By |  |  |  |
| `isactive` | character(1) |  |  | Active |  |  |  |
| `name` | character varying(60) |  |  | Name |  |  |  |
| `sso_applicationclientid` | character varying(100) |  |  | Application Client ID |  |  |  |
| `sso_applicationlogouturl` | character varying(1000) |  |  | Application Logout URL |  |  |  |
| `sso_applicationredirecturis` | character varying(1000) |  |  | Application Redirect URIs |  |  |  |
| `sso_applicationsecretkey` | character varying(100) |  |  | Application Secret Key |  |  |  |
| `sso_authorizationtenantid` | character varying(100) |  |  | Tenant ID |  |  |  |
| `sso_principalconfig_id` | numeric(10,0) | PK | yes | SSO Configuration |  |  |  |
| `sso_principalconfig_uu` | character varying(36) |  |  | SSO Configuration UU |  |  |  |
| `updated` | timestamp without time zone |  |  | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  |  | Updated By |  |  |  |
| `isdefault` | character(1) |  |  | Default |  |  |  |
| `sso_provider` | character varying(22) |  | yes | SSO Provider |  |  |  |
| `sso_applicationdiscoveryuri` | character varying(4000) |  |  | Application Discovery URI |  |  |  |
| `sso_idempmonitorredirecturis` | character varying(1000) |  |  | iDempiere Monitor Redirect URIs |  |  |  |
| `sso_osgiredirecturis` | character varying(1000) |  |  | Felix Web Console Redirect URIs |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.sso_principalconfig.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
