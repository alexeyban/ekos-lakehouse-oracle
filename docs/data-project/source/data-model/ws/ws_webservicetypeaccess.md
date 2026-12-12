---
title: "WS_WEBSERVICETYPEACCESS"
order: 6
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.4270ee
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# WS_WEBSERVICETYPEACCESS

Area [WS](../../../source/data-model/ws/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.idempiere.webservices.model.X_WS_WebServiceTypeAccess`, access level 6 - System - Client.

## Columns

11 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `ad_role_id` | Role | numeric(10,0) | PK → [AD_ROLE](../../../source/data-model/ad/ad_role.md) | yes |  | Responsibility Role |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `isreadwrite` | Read Write | character(1) |  | yes | `Y` yes, `N` no | Field is read / write; default `'Y'::bpchar` |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `ws_webservicetype_id` | Web Service Type | numeric(10,0) | PK → [WS_WEBSERVICETYPE](../../../source/data-model/ws/ws_webservicetype.md) | yes |  | Web Service Type |
| `ws_webservicetypeaccess_uu` | WS_WebServiceTypeAccess_UU | character varying(36) |  |  |  | WS_WebServiceTypeAccess_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ws_webservicetypeaccess.ws_webservicetypeaccess_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ws_webservicetypeaccess.ws_webservicetypeaccess_isreadwrite_check` | `isreadwrite = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | ws_webservicetypeaccess.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [WS_WEBSERVICETYPE](../../../source/data-model/ws/ws_webservicetype.md) | ws_webservicetypeaccess.ws_webservicetype_id → ws_webservicetype.ws_webservicetype_id | CASCADE |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_ROLE ||--o{ WS_WEBSERVICETYPEACCESS : ""
  WS_WEBSERVICETYPE ||--o{ WS_WEBSERVICETYPEACCESS : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Schema history

35 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | WS_WEBSERVICETYPEACCESS_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2014-07-16T08:33 | i2.0z | `drop_constraint` |  | IDEMPIERE-2055 |
| 2014-07-16T08:33 | i2.0z | `drop_constraint` |  | IDEMPIERE-2055 |
| 2014-07-16T08:33 | i2.0z | `add_constraint` |  | IDEMPIERE-2055 |
| 2014-07-16T08:33 | i2.0z | `add_constraint` |  | IDEMPIERE-2055 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ws_webservicetypeaccess.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
