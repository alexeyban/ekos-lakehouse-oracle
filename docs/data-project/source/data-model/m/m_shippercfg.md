---
title: "M_SHIPPERCFG"
order: 106
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.38fa2d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_SHIPPERCFG

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_ShipperCfg`, access level 6 - System - Client.

## Columns

19 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record; default `NULL::character varying` |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `isinternational` | International | character(1) |  | yes | `Y` yes, `N` no | International; default `'N'::bpchar` |
| `isonline` | Online Access | character(1) |  | yes | `Y` yes, `N` no | Can be accessed online; default `'N'::bpchar` |
| `isresidential` | Residential | character(1) |  | yes | `Y` yes, `N` no | Residential; default `'N'::bpchar` |
| `issaturdaydelivery` | Saturday Delivery | character(1) |  | yes | `Y` yes, `N` no | Saturday Delivery; default `'N'::bpchar` |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `shippingservicecode` | Service Code | character varying(40) |  |  |  | Service Code; default `NULL::character varying` |
| `trackingurl` | Tracking URL | character varying(120) |  |  |  | URL of the shipper to track shipments; default `NULL::character varying` |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `m_shippercfg_id` | Shipper Configuration | numeric(10,0) | PK | yes |  | Shipper Configuration |
| `m_shippercfg_uu` | M_ShipperCfg_UU | character varying(36) |  |  |  | M_ShipperCfg_UU; default `NULL::character varying` |
| `m_shippingprocessorcfg_id` | Shipping Processor Configuration | numeric(10,0) | → [M_SHIPPINGPROCESSORCFG](../../../source/data-model/m/m_shippingprocessorcfg.md) |  |  | Shipping Processor Configuration; default `NULL::numeric` |
| `copyfrom` | Copy From | character(1) |  |  |  | Copy From Record; default `NULL::bpchar` |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_shippercfg.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
