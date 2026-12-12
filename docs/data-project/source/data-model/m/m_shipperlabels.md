---
title: "M_SHIPPERLABELS"
order: 107
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.eaa0b9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_SHIPPERLABELS

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_ShipperLabels`, access level 3 - Client - Org.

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
| `labelprintmethod` | Label Print Method | character(1) |  |  | `E` Eltron, `I` Image, `Z` Zebra | Label Print Method; default `NULL::bpchar` |
| `m_shipper_id` | Shipper | numeric(10,0) | → [M_SHIPPER](../../../source/data-model/m/m_shipper.md) | yes |  | Method or manner of product delivery |
| `m_shipperlabels_id` | Shipper Labels | numeric(10,0) | PK | yes |  | Shipper Labels |
| `m_shipperlabels_uu` | M_ShipperLabels_UU | character varying(36) |  |  |  | M_ShipperLabels_UU; default `NULL::character varying` |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `m_shipperlabelscfg_id` | Shipper Labels Configuration | numeric(10,0) | → [M_SHIPPERLABELSCFG](../../../source/data-model/m/m_shipperlabelscfg.md) | yes |  | Shipper Labels Configuration |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `m_shipperlabels.m_shipperlabels_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_shipperlabels.m_shipperlabels_isdefault_check` | `isdefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [M_SHIPPER](../../../source/data-model/m/m_shipper.md) | m_shipperlabels.m_shipper_id → m_shipper.m_shipper_id | NO ACTION |
| [M_SHIPPERLABELSCFG](../../../source/data-model/m/m_shipperlabelscfg.md) | m_shipperlabels.m_shipperlabelscfg_id → m_shipperlabelscfg.m_shipperlabelscfg_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [M_PACKAGE](../../../source/data-model/m/m_package.md) | m_package.m_shipperlabels_id → m_shipperlabels.m_shipperlabels_id | NO ACTION |
| [M_SHIPPINGTRANSACTION](../../../source/data-model/m/m_shippingtransaction.md) | m_shippingtransaction.m_shipperlabels_id → m_shipperlabels.m_shipperlabels_id | NO ACTION |

```mermaid
erDiagram
  M_SHIPPER ||--o{ M_SHIPPERLABELS : ""
  M_SHIPPERLABELS ||--o{ M_PACKAGE : ""
  M_SHIPPERLABELS ||--o{ M_SHIPPINGTRANSACTION : ""
  M_SHIPPERLABELSCFG ||--o{ M_SHIPPERLABELS : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `LABELPRINTMETHOD` | `E` | Eltron |
| `LABELPRINTMETHOD` | `I` | Image |
| `LABELPRINTMETHOD` | `Z` | Zebra |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

52 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_SHIPPERLABELS_UU | IDEMPIERE-3862 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_shipperlabels.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
