---
title: "AD_AUTHORIZATIONSCOPEPROV"
order: 18
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.f385da
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_AUTHORIZATIONSCOPEPROV

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_AuthorizationScopeProv`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_authorizationscopeprov_id` | numeric(10,0) | PK | yes | Authorization Scope Provider |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `ad_authorizationscopeprov_uu` | character varying(36) |  |  | AD_AuthorizationScopeProv_UU |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_authorizationprovider_id` | numeric(10,0) |  |  | Authorization Provider | [AD_AUTHORIZATIONPROVIDER](../../../source/data-model/ad/ad_authorizationprovider.md) |  |  |
| `ad_authorizationscope` | character varying(10) |  | yes | Authorization Scope |  |  |  |
| `scopeurl` | character varying(2000) |  | yes | Scope URL |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2021-02-24T18:58 | i8.2 | `add_column` | CreatedBy | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `create_table` |  | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `create_index` |  | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `add_column` | AD_Org_ID | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `add_constraint` |  | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `add_column` | AD_AuthorizationScope | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `add_column` | UpdatedBy | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `add_column` | Created | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `create_index` |  | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `add_column` | AD_Client_ID | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `add_column` | AD_Org_ID | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `add_column` | Updated | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `modify_column` | AD_AuthorizationScope | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `add_column` | UpdatedBy | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `add_column` | ScopeURL | IDEMPIERE-3101 |

## Notes

<!-- ekos:manual id="table.ad_authorizationscopeprov.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
