---
title: "M_SHIPPERPICKUPTYPES"
order: 111
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.e3da1a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_SHIPPERPICKUPTYPES

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_ShipperPickupTypes`, access level 3 - Client - Org.

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `isdefault` | Default | character(1) |  | yes | `Y` yes, `N` no | Default value; default `'N'::bpchar` |
| `m_shipper_id` | Shipper | numeric(10,0) | → [M_SHIPPER](../../../source/data-model/m/m_shipper.md) | yes |  | Method or manner of product delivery |
| `m_shipperpickuptypes_id` | Shipper Pickup Types | numeric(10,0) | PK | yes |  | Shipper Pickup Types |
| `m_shipperpickuptypes_uu` | M_ShipperPickupTypes_UU | character varying(36) |  |  |  | M_ShipperPickupTypes_UU; default `NULL::character varying` |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `m_shipperpickuptypescfg_id` | Shipper Pickup Types Configuration | numeric(10,0) | → [M_SHIPPERPICKUPTYPESCFG](../../../source/data-model/m/m_shipperpickuptypescfg.md) | yes |  | Shipper Pickup Types Configuration |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |

## Check constraints

| name | expression |
|---|---|
| `m_shipperpickuptypes.m_shipperpickuptypes_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_shipperpickuptypes.m_shipperpickuptypes_isdefault_check` | `isdefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [M_SHIPPER](../../../source/data-model/m/m_shipper.md) | m_shipperpickuptypes.m_shipper_id → m_shipper.m_shipper_id | NO ACTION |
| [M_SHIPPERPICKUPTYPESCFG](../../../source/data-model/m/m_shipperpickuptypescfg.md) | m_shipperpickuptypes.m_shipperpickuptypescfg_id → m_shipperpickuptypescfg.m_shipperpickuptypescfg_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [M_PACKAGE](../../../source/data-model/m/m_package.md) | m_package.m_shipperpickuptypes_id → m_shipperpickuptypes.m_shipperpickuptypes_id | NO ACTION |
| [M_SHIPPINGTRANSACTION](../../../source/data-model/m/m_shippingtransaction.md) | m_shippingtransaction.m_shipperpickuptypes_id → m_shipperpickuptypes.m_shipperpickuptypes_id | NO ACTION |

```mermaid
erDiagram
  M_SHIPPER ||--o{ M_SHIPPERPICKUPTYPES : ""
  M_SHIPPERPICKUPTYPES ||--o{ M_PACKAGE : ""
  M_SHIPPERPICKUPTYPES ||--o{ M_SHIPPINGTRANSACTION : ""
  M_SHIPPERPICKUPTYPESCFG ||--o{ M_SHIPPERPICKUPTYPES : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

46 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_SHIPPERPICKUPTYPES_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_shipperpickuptypes.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
