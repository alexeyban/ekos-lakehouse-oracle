---
title: "AD_AUTHORIZATIONPROVIDER"
order: 17
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.249a6d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_AUTHORIZATIONPROVIDER

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_AuthorizationProvider`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_authorizationprovider_id` | numeric(10,0) | PK | yes | Authorization Provider |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `ad_authorizationprovider_uu` | character varying(36) |  |  | AD_AuthorizationProvider_UU |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `authorizationendpoint` | character varying(2000) |  | yes | Authorization Endpoint |  |  |  |
| `tokenendpoint` | character varying(2000) |  | yes | Token Endpoint |  |  |  |
| `revokeendpoint` | character varying(2000) |  |  | Revoke Endpoint |  |  |  |
| `ad_authorizationtype` | character varying(10) |  | yes | Authorization Type |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

44 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2021-02-24T18:58 | i8.2 | `add_column` | AD_AuthorizationType | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `add_column` | Created | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `add_column` | AD_Org_ID | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `add_column` | AD_Org_ID | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `modify_column` | TokenEndpoint | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `add_column` | AD_AuthorizationType | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `add_column` | Description | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `add_column` | UpdatedBy | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `add_column` | Created | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `modify_column` | AuthorizationEndpoint | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `modify_column` | TokenEndpoint | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `add_column` | CreatedBy | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `create_table` |  | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `modify_column` | AuthorizationEndpoint | IDEMPIERE-3101 |
| 2021-02-24T18:58 | i8.2 | `create_table` |  | IDEMPIERE-3101 |

## Notes

<!-- ekos:manual id="table.ad_authorizationprovider.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
