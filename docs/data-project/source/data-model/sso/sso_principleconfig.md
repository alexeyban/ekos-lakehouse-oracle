---
title: "SSO_PRINCIPLECONFIG"
order: 2
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.99018c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# SSO_PRINCIPLECONFIG

Area [SSO](../../../source/data-model/sso/index.md) · class **unclassified** (proposed) · from DDL (postgres)

## Columns

15 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | type | required |
|---|---|---|
| `AD_Client_ID` | NUMERIC(10) |  |
| `AD_Org_ID` | NUMERIC(10) |  |
| `Created` | TIMESTAMP |  |
| `CreatedBy` | NUMERIC(10) |  |
| `IsActive` | CHAR(1) |  |
| `Name` | VARCHAR(60) |  |
| `SSO_ApplicationClientID` | VARCHAR(100) | yes |
| `SSO_ApplicationLogoutURL` | VARCHAR(1000) |  |
| `SSO_ApplicationRedirectURIs` | VARCHAR(1000) |  |
| `SSO_ApplicationSecretKey` | VARCHAR(100) |  |
| `SSO_AuthorizationTenantID` | VARCHAR(100) | yes |
| `SSO_PrincipleConfig_ID` | NUMERIC(10) | yes |
| `SSO_PrincipleConfig_UU` | VARCHAR(36) |  |
| `Updated` | TIMESTAMP |  |
| `UpdatedBy` | NUMERIC(10) |  |

key is given for 1 of 15 rows only: `SSO_PrincipleConfig_ID` (PK).

notes is given for 1 of 15 rows only: `SSO_ApplicationSecretKey` (⚠️ may hold personal data (credential)).

## Check constraints

| name | expression |
|---|---|
|  | `IsActive IN ('Y', 'N')` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

_None._

## Schema history

32 change(s); the latest:

release: iD11 (all 15 rows).

tickets: IDEMPIERE-5346 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2023-07-11T16:56 | `rename_table` |  |
| 2023-07-11T16:56 | `rename_table` |  |
| 2023-01-19T14:24 | `add_column` | SSO_IDempMonitorRedirectURIs |
| 2023-01-19T14:24 | `add_column` | SSO_OSGIRedirectURIs |
| 2023-01-19T14:24 | `add_column` | SSO_OSGIRedirectURIs |
| 2023-01-19T14:24 | `add_column` | SSO_IDempMonitorRedirectURIs |
| 2022-09-12T18:00 | `add_column` | SSO_ApplicationDiscoveryURI |
| 2022-09-12T18:00 | `modify_column` | SSO_AuthorizationTenantID |
| 2022-09-12T18:00 | `modify_column` | SSO_ApplicationRedirectURIs |
| 2022-09-12T18:00 | `create_table` |  |
| 2022-09-12T18:00 | `modify_column` | SSO_PrincipleConfig_ID |
| 2022-09-12T18:00 | `modify_column` | SSO_ApplicationClientID |
| 2022-09-12T18:00 | `add_column` | IsDefault |
| 2022-09-12T18:00 | `add_column` | SSO_Provider |
| 2022-09-12T18:00 | `add_column` | SSO_ApplicationDomain |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.sso_principleconfig.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
