---
title: "M_PRODUCTPRICEVENDORBREAK"
order: 77
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.5f10f5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_PRODUCTPRICEVENDORBREAK

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_ProductPriceVendorBreak`, access level 3 - Client - Org.

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `breakvalue` | Break Value | numeric |  | yes | Low Value of trade discount break level |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  | Identifies a Business Partner |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `m_pricelist_version_id` | Price List Version | numeric(10,0) | → [M_PRICELIST_VERSION](../../../source/data-model/m/m_pricelist_version.md) | yes | Identifies a unique instance of a Price List |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) | yes | Product, Service, Item |
| `pricelimit` | Limit Price | numeric |  | yes | Lowest price for a product |
| `pricelist` | List Price | numeric |  | yes | List Price |
| `pricestd` | Standard Price | numeric |  | yes | Standard Price |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `m_productpricevendorbreak_id` | Product Price Break | numeric(10,0) | PK | yes | Product Price Break |
| `m_productpricevendorbreak_uu` | M_ProductPriceVendorBreak_UU | character varying(36) |  |  | M_ProductPriceVendorBreak_UU; default `NULL::character varying` |

values is given for 1 of 16 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `m_productpricevendorbreak.m_productpricevendorbreak_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | m_productpricevendorbreak.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [M_PRICELIST_VERSION](../../../source/data-model/m/m_pricelist_version.md) | m_productpricevendorbreak.m_pricelist_version_id → m_pricelist_version.m_pricelist_version_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_productpricevendorbreak.m_product_id → m_product.m_product_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_BPARTNER ||--o{ M_PRODUCTPRICEVENDORBREAK : ""
  M_PRICELIST_VERSION ||--o{ M_PRODUCTPRICEVENDORBREAK : ""
  M_PRODUCT ||--o{ M_PRODUCTPRICEVENDORBREAK : ""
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
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |

## Schema history

28 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `create_index` |  | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_PRODUCTPRICEVENDORBREAK_UU | IDEMPIERE-3862 |
| 2015-05-27T12:38 | i2.1 | `create_index` |  | IDEMPIERE-2540 |
| 2015-05-27T12:38 | i2.1 | `create_index` |  | IDEMPIERE-2540 |
| 2015-03-25T12:55 | i2.1 | `modify_column` | C_BPartner_ID | IDEMPIERE-2540 |
| 2015-03-25T12:55 | i2.1 | `modify_column` | C_BPartner_ID | IDEMPIERE-2540 |
| 2015-03-25T12:55 | i2.1 | `drop_constraint` |  | IDEMPIERE-2540 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_productpricevendorbreak.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
