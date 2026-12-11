---
title: "WS_WEBSERVICETYPEACCESS"
order: 6
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6f16c4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# WS_WEBSERVICETYPEACCESS

Area [WS](../../../source/data-model/ws/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.idempiere.webservices.model.X_WS_WebServiceTypeAccess`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_role_id` | numeric(10,0) | PK | yes | Role | [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `isreadwrite` | character(1) |  | yes | Read Write |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ws_webservicetype_id` | numeric(10,0) | PK | yes | Web Service Type | [WS_WEBSERVICETYPE](../../../source/data-model/ws/ws_webservicetype.md) |  |  |
| `ws_webservicetypeaccess_uu` | character varying(36) |  |  | WS_WebServiceTypeAccess_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.ws_webservicetypeaccess.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
