---
title: "Logical model — SSO"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-LOG
purpose: "Entities, attributes, relationships and cardinality of the source, independent of the engine."
owner: "Data Architect"
status: generated
version: 2.8ef836
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Logical model — SSO

Entities of area **SSO** with their attributes and relationships, independent of the engine: a logical type instead of the engine's, no indexes. The columns every table carries are on the [logical model](../../source/logical-model.md) page, not repeated here.

```mermaid
erDiagram
  SSO_PRINCIPALCONFIG {
    text sso_applicationclientid "Application Client ID"
    text sso_applicationlogouturl "Application Logout URL"
    text sso_applicationredirecturis "Application Redirect URIs"
    text sso_applicationsecretkey "Application Secret Key"
    text sso_authorizationtenantid "Tenant ID"
    identifier sso_principalconfig_id PK "SSO Configuration"
    text sso_principalconfig_uu "SSO Configuration UU"
    flag isdefault "Default"
    code sso_provider "SSO Provider"
    text sso_applicationdiscoveryuri "Application Discovery URI"
    text sso_idempmonitorredirecturis "iDempiere Monitor Redirect URIs"
    text sso_osgiredirecturis "Felix Web Console Redirect URIs"
  }
  SSO_PRINCIPLECONFIG {
    text SSO_ApplicationClientID
    text SSO_ApplicationLogoutURL
    text SSO_ApplicationRedirectURIs
    text SSO_ApplicationSecretKey
    text SSO_AuthorizationTenantID
    identifier SSO_PrincipleConfig_ID PK
    text SSO_PrincipleConfig_UU
  }
```

**Coded columns** (their values and meanings are on the table page): [SSO_PRINCIPALCONFIG.sso_provider](../../source/data-model/sso/sso_principalconfig.md#codes).
