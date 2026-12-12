---
title: "Data dictionary — SSO"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-DICT
purpose: "Every source column with its business name, meaning and allowed values."
owner: "Data Steward"
status: generated
version: 2.6e1ea9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Data dictionary — SSO

Every column of area **SSO**. Allowed values come from code lists, the application model's yes/no columns, check constraints and references; no value is ever read from a row.

| table | column | type | nullable | logical type | business name | description | allowed values |
|---|---|---|---|---|---|---|---|
| [SSO_PRINCIPALCONFIG](../../source/data-model/sso/sso_principalconfig.md) | `ad_client_id` | numeric(10,0) | yes | identifier | Tenant | Tenant for this installation. |  |
| [SSO_PRINCIPALCONFIG](../../source/data-model/sso/sso_principalconfig.md) | `ad_org_id` | numeric(10,0) | yes | identifier | Organization | Organizational entity within tenant |  |
| [SSO_PRINCIPALCONFIG](../../source/data-model/sso/sso_principalconfig.md) | `created` | timestamp without time zone | yes | timestamp | Created | Date this record was created |  |
| [SSO_PRINCIPALCONFIG](../../source/data-model/sso/sso_principalconfig.md) | `createdby` | numeric(10,0) | yes | number | Created By | User who created this records |  |
| [SSO_PRINCIPALCONFIG](../../source/data-model/sso/sso_principalconfig.md) | `isactive` | character(1) | yes | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [SSO_PRINCIPALCONFIG](../../source/data-model/sso/sso_principalconfig.md) | `name` | character varying(60) | yes | text | Name | Alphanumeric identifier of the entity |  |
| [SSO_PRINCIPALCONFIG](../../source/data-model/sso/sso_principalconfig.md) | `sso_applicationclientid` | character varying(100) | yes | text | Application Client ID | SSO Application Client ID |  |
| [SSO_PRINCIPALCONFIG](../../source/data-model/sso/sso_principalconfig.md) | `sso_applicationlogouturl` | character varying(1000) | yes | text | Application Logout URL | SSO Application Logout URL |  |
| [SSO_PRINCIPALCONFIG](../../source/data-model/sso/sso_principalconfig.md) | `sso_applicationredirecturis` | character varying(1000) | yes | text | Application Redirect URIs | SSO Application Redirect URIs |  |
| [SSO_PRINCIPALCONFIG](../../source/data-model/sso/sso_principalconfig.md) | `sso_applicationsecretkey` | character varying(100) | yes | text | Application Secret Key | SSO Application Secret Key |  |
| [SSO_PRINCIPALCONFIG](../../source/data-model/sso/sso_principalconfig.md) | `sso_authorizationtenantid` | character varying(100) | yes | text | Tenant ID | SSO Tenant ID |  |
| [SSO_PRINCIPALCONFIG](../../source/data-model/sso/sso_principalconfig.md) | `sso_principalconfig_id` | numeric(10,0) | no | identifier | SSO Configuration | SSO Configuration |  |
| [SSO_PRINCIPALCONFIG](../../source/data-model/sso/sso_principalconfig.md) | `sso_principalconfig_uu` | character varying(36) | yes | text | SSO Configuration UU | SSO Configuration UU |  |
| [SSO_PRINCIPALCONFIG](../../source/data-model/sso/sso_principalconfig.md) | `updated` | timestamp without time zone | yes | timestamp | Updated | Date this record was updated |  |
| [SSO_PRINCIPALCONFIG](../../source/data-model/sso/sso_principalconfig.md) | `updatedby` | numeric(10,0) | yes | number | Updated By | User who updated this records |  |
| [SSO_PRINCIPALCONFIG](../../source/data-model/sso/sso_principalconfig.md) | `isdefault` | character(1) | yes | flag | Default | Default value | `Y`, `N`<br>check `isdefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [SSO_PRINCIPALCONFIG](../../source/data-model/sso/sso_principalconfig.md) | `sso_provider` | character varying(22) | no | code | SSO Provider | Single Sign-On (SSO) Providers ( Microsoft Azure , Google, Jump Cloud etc..) | `OIDC` = OpenID Connect |
| [SSO_PRINCIPALCONFIG](../../source/data-model/sso/sso_principalconfig.md) | `sso_applicationdiscoveryuri` | character varying(4000) | yes | text | Application Discovery URI | SSO Application Discovery URI |  |
| [SSO_PRINCIPALCONFIG](../../source/data-model/sso/sso_principalconfig.md) | `sso_idempmonitorredirecturis` | character varying(1000) | yes | text | iDempiere Monitor Redirect URIs | iDempiere Monitor Redirect URIs |  |
| [SSO_PRINCIPALCONFIG](../../source/data-model/sso/sso_principalconfig.md) | `sso_osgiredirecturis` | character varying(1000) | yes | text | Felix Web Console Redirect URIs | Apache Felix Web Console Bundles Redirect URIs |  |
| [SSO_PRINCIPLECONFIG](../../source/data-model/sso/sso_principleconfig.md) | `AD_Client_ID` | NUMERIC(10) | yes | identifier |  |  |  |
| [SSO_PRINCIPLECONFIG](../../source/data-model/sso/sso_principleconfig.md) | `AD_Org_ID` | NUMERIC(10) | yes | identifier |  |  |  |
| [SSO_PRINCIPLECONFIG](../../source/data-model/sso/sso_principleconfig.md) | `Created` | TIMESTAMP | yes | timestamp |  |  |  |
| [SSO_PRINCIPLECONFIG](../../source/data-model/sso/sso_principleconfig.md) | `CreatedBy` | NUMERIC(10) | yes | number |  |  |  |
| [SSO_PRINCIPLECONFIG](../../source/data-model/sso/sso_principleconfig.md) | `IsActive` | CHAR(1) | yes | flag |  |  | check `IsActive IN ('Y', 'N')` |
| [SSO_PRINCIPLECONFIG](../../source/data-model/sso/sso_principleconfig.md) | `Name` | VARCHAR(60) | yes | text |  |  |  |
| [SSO_PRINCIPLECONFIG](../../source/data-model/sso/sso_principleconfig.md) | `SSO_ApplicationClientID` | VARCHAR(100) | no | text |  |  |  |
| [SSO_PRINCIPLECONFIG](../../source/data-model/sso/sso_principleconfig.md) | `SSO_ApplicationLogoutURL` | VARCHAR(1000) | yes | text |  |  |  |
| [SSO_PRINCIPLECONFIG](../../source/data-model/sso/sso_principleconfig.md) | `SSO_ApplicationRedirectURIs` | VARCHAR(1000) | yes | text |  |  |  |
| [SSO_PRINCIPLECONFIG](../../source/data-model/sso/sso_principleconfig.md) | `SSO_ApplicationSecretKey` | VARCHAR(100) | yes | text |  |  |  |
| [SSO_PRINCIPLECONFIG](../../source/data-model/sso/sso_principleconfig.md) | `SSO_AuthorizationTenantID` | VARCHAR(100) | no | text |  |  |  |
| [SSO_PRINCIPLECONFIG](../../source/data-model/sso/sso_principleconfig.md) | `SSO_PrincipleConfig_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [SSO_PRINCIPLECONFIG](../../source/data-model/sso/sso_principleconfig.md) | `SSO_PrincipleConfig_UU` | VARCHAR(36) | yes | text |  |  |  |
| [SSO_PRINCIPLECONFIG](../../source/data-model/sso/sso_principleconfig.md) | `Updated` | TIMESTAMP | yes | timestamp |  |  |  |
| [SSO_PRINCIPLECONFIG](../../source/data-model/sso/sso_principleconfig.md) | `UpdatedBy` | NUMERIC(10) | yes | number |  |  |  |
