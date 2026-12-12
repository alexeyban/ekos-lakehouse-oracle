---
title: "M_PRODUCTPRICE"
order: 76
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.cf4c13
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_PRODUCTPRICE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_ProductPrice`, access level 3 - Client - Org.

## Columns

14 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `m_pricelist_version_id` | Price List Version | numeric(10,0) | → [M_PRICELIST_VERSION](../../../source/data-model/m/m_pricelist_version.md) | yes | Identifies a unique instance of a Price List |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) | yes | Product, Service, Item |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `pricelist` | List Price | numeric |  | yes | List Price; default `0` |
| `pricestd` | Standard Price | numeric |  | yes | Standard Price; default `0` |
| `pricelimit` | Limit Price | numeric |  | yes | Lowest price for a product; default `0` |
| `m_productprice_uu` | M_ProductPrice_UU | character varying(36) |  |  | M_ProductPrice_UU; default `NULL::character varying` |
| `m_productprice_id` | Product Price | numeric(10,0) | PK | yes | Intersection between a Product and a Price List Version; default `NULL::numeric` |

values is given for 1 of 14 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `m_productprice.m_productprice_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [M_PRICELIST_VERSION](../../../source/data-model/m/m_pricelist_version.md) | m_productprice.m_pricelist_version_id → m_pricelist_version.m_pricelist_version_id | CASCADE |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_productprice.m_product_id → m_product.m_product_id | CASCADE |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  M_PRICELIST_VERSION ||--o{ M_PRODUCTPRICE : ""
  M_PRODUCT ||--o{ M_PRODUCTPRICE : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_app, deleted_by_cascade**
- change log: **unknown**
- evidence: 4 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base.process` | read, delete |
| routine | [M_PRICELIST_CREATE](../../../source/logic/m_pricelist_create.md) | read, insert, update |
| component | `org.adempiere.base` | read |
| component | `org.adempiere.base.callout` | read |
| routine | [BOMPRICELIMIT](../../../source/logic/bompricelimit.md) | read |
| routine | [BOMPRICELIST](../../../source/logic/bompricelist.md) | read |
| routine | [BOMPRICESTD](../../../source/logic/bompricestd.md) | read |
| routine | [Bompricelimit](../../../source/logic/bompricelimit.md) | read |
| routine | [Bompricelist](../../../source/logic/bompricelist.md) | read |
| routine | [Bompricestd](../../../source/logic/bompricestd.md) | read |
| routine | [bompricelimit](../../../source/logic/bompricelimit.md) | read |
| routine | [bompricelist](../../../source/logic/bompricelist.md) | read |
| routine | [bompricestd](../../../source/logic/bompricestd.md) | read |
| routine | `m_product_substituterelated_v` | read |
| routine | `rv_m_forecast` | read |
| routine | `rv_warehouseprice` | read |

## Schema history

17 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_PRODUCTPRICE_UU | IDEMPIERE-3862 |
| 2015-10-16T08:47 | i2.1z | `add_constraint` |  | IDEMPIERE-2811 |
| 2015-10-16T08:47 | i2.1z | `add_constraint` |  | IDEMPIERE-2811 |
| 2015-10-16T08:47 | i2.1z | `drop_constraint` |  | IDEMPIERE-2811 |
| 2015-10-16T08:47 | i2.1z | `drop_constraint` |  | IDEMPIERE-2811 |
| 2015-10-16T08:47 | i2.1z | `add_constraint` |  | IDEMPIERE-2811 |
| 2015-10-16T08:47 | i2.1z | `add_column` | M_ProductPrice_ID | IDEMPIERE-2811 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_productprice.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
