---
title: "M_SHIPPERPACKAGING"
order: 109
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.b972ac
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_SHIPPERPACKAGING

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_ShipperPackaging`, access level 3 - Client - Org.

## Columns

14 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `isdefault` | Default | character(1) |  | yes | `Y` yes, `N` no | Default value; default `'N'::bpchar` |
| `m_shipper_id` | Shipper | numeric(10,0) | → [M_SHIPPER](../../../source/data-model/m/m_shipper.md) | yes |  | Method or manner of product delivery |
| `m_shipperpackaging_id` | Shipper Packaging | numeric(10,0) | PK | yes |  | Shipper Packaging |
| `m_shipperpackaging_uu` | M_ShipperPackaging_UU | character varying(36) |  |  |  | M_ShipperPackaging_UU; default `NULL::character varying` |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `weight` | Weight | numeric |  |  |  | Weight of a product |
| `m_shipperpackagingcfg_id` | Shipper Packaging Configuration | numeric(10,0) | → [M_SHIPPERPACKAGINGCFG](../../../source/data-model/m/m_shipperpackagingcfg.md) | yes |  | Shipper Packaging Configuration |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `m_shipperpackaging.m_shipperpackaging_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_shipperpackaging.m_shipperpackaging_isdefault_check` | `isdefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [M_SHIPPER](../../../source/data-model/m/m_shipper.md) | m_shipperpackaging.m_shipper_id → m_shipper.m_shipper_id | NO ACTION |
| [M_SHIPPERPACKAGINGCFG](../../../source/data-model/m/m_shipperpackagingcfg.md) | m_shipperpackaging.m_shipperpackagingcfg_id → m_shipperpackagingcfg.m_shipperpackagingcfg_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [M_PACKAGE](../../../source/data-model/m/m_package.md) | m_package.m_shipperpackaging_id → m_shipperpackaging.m_shipperpackaging_id | NO ACTION |
| [M_SHIPPINGTRANSACTION](../../../source/data-model/m/m_shippingtransaction.md) | m_shippingtransaction.m_shipperpackaging_id → m_shipperpackaging.m_shipperpackaging_id | NO ACTION |

```mermaid
erDiagram
  M_SHIPPER ||--o{ M_SHIPPERPACKAGING : ""
  M_SHIPPERPACKAGING ||--o{ M_PACKAGE : ""
  M_SHIPPERPACKAGING ||--o{ M_SHIPPINGTRANSACTION : ""
  M_SHIPPERPACKAGINGCFG ||--o{ M_SHIPPERPACKAGING : ""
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
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_SHIPPERPACKAGING_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_shipperpackaging.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
