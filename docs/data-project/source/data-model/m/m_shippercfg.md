---
title: "M_SHIPPERCFG"
order: 106
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.92dcbc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_SHIPPERCFG

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_ShipperCfg`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `isinternational` | character(1) |  | yes | International |  |  |  |
| `isonline` | character(1) |  | yes | Online Access |  |  |  |
| `isresidential` | character(1) |  | yes | Residential |  |  |  |
| `issaturdaydelivery` | character(1) |  | yes | Saturday Delivery |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `shippingservicecode` | character varying(40) |  |  | Service Code |  |  |  |
| `trackingurl` | character varying(120) |  |  | Tracking URL |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `m_shippercfg_id` | numeric(10,0) | PK | yes | Shipper Configuration |  |  |  |
| `m_shippercfg_uu` | character varying(36) |  |  | M_ShipperCfg_UU |  |  |  |
| `m_shippingprocessorcfg_id` | numeric(10,0) |  |  | Shipping Processor Configuration | [M_SHIPPINGPROCESSORCFG](../../../source/data-model/m/m_shippingprocessorcfg.md) |  |  |
| `copyfrom` | character(1) |  |  | Copy From |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `m_shippercfg.x_shipper_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_shippercfg.x_shipper_isinternational_check` | `isinternational = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_shippercfg.x_shipper_isonline_check` | `isonline = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_shippercfg.x_shipper_isresidential_check` | `isresidential = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_shippercfg.x_shipper_issaturdaydelivery_check` | `issaturdaydelivery = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [M_SHIPPINGPROCESSORCFG](../../../source/data-model/m/m_shippingprocessorcfg.md) | m_shippercfg.m_shippingprocessorcfg_id → m_shippingprocessorcfg.m_shippingprocessorcfg_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [M_SHIPPER](../../../source/data-model/m/m_shipper.md) | m_shipper.m_shippercfg_id → m_shippercfg.m_shippercfg_id | NO ACTION |
| [M_SHIPPERLABELSCFG](../../../source/data-model/m/m_shipperlabelscfg.md) | m_shipperlabelscfg.m_shippercfg_id → m_shippercfg.m_shippercfg_id | NO ACTION |
| [M_SHIPPERPACKAGINGCFG](../../../source/data-model/m/m_shipperpackagingcfg.md) | m_shipperpackagingcfg.m_shippercfg_id → m_shippercfg.m_shippercfg_id | NO ACTION |
| [M_SHIPPERPICKUPTYPESCFG](../../../source/data-model/m/m_shipperpickuptypescfg.md) | m_shipperpickuptypescfg.m_shippercfg_id → m_shippercfg.m_shippercfg_id | NO ACTION |

```mermaid
erDiagram
  M_SHIPPERCFG ||--o{ M_SHIPPER : ""
  M_SHIPPERCFG ||--o{ M_SHIPPERLABELSCFG : ""
  M_SHIPPERCFG ||--o{ M_SHIPPERPACKAGINGCFG : ""
  M_SHIPPERCFG ||--o{ M_SHIPPERPICKUPTYPESCFG : ""
  M_SHIPPINGPROCESSORCFG ||--o{ M_SHIPPERCFG : ""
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
| component | `org.adempiere.base.callout` | read |  |  |

## Schema history

39 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_constraint` |  | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | SHIPPINGSERVICECODE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | TRACKINGURL | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.m_shippercfg.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
