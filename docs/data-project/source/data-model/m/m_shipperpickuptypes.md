---
title: "M_SHIPPERPICKUPTYPES"
order: 111
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0e95c4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_SHIPPERPICKUPTYPES

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_ShipperPickupTypes`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `isdefault` | character(1) |  | yes | Default |  |  |  |
| `m_shipper_id` | numeric(10,0) |  | yes | Shipper | [M_SHIPPER](../../../source/data-model/m/m_shipper.md) |  |  |
| `m_shipperpickuptypes_id` | numeric(10,0) | PK | yes | Shipper Pickup Types |  |  |  |
| `m_shipperpickuptypes_uu` | character varying(36) |  |  | M_ShipperPickupTypes_UU |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `m_shipperpickuptypescfg_id` | numeric(10,0) |  | yes | Shipper Pickup Types Configuration | [M_SHIPPERPICKUPTYPESCFG](../../../source/data-model/m/m_shipperpickuptypescfg.md) |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.m_shipperpickuptypes.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
