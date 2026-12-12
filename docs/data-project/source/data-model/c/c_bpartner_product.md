---
title: "C_BPARTNER_PRODUCT"
order: 27
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.4eb73a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_BPARTNER_PRODUCT

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_BPartner_Product`, access level 3 - Client - Org.

## Columns

18 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_bpartner_id` | Business Partner | numeric(10,0) | PK → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | yes |  | Identifies a Business Partner |
| `m_product_id` | Product | numeric(10,0) | PK → [M_PRODUCT](../../../source/data-model/m/m_product.md) | yes |  | Product, Service, Item |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `shelflifeminpct` | Min Shelf Life % | numeric(10,0) |  | yes |  | Minimum Shelf Life in percent based on Product Instance Guarantee Date |
| `shelflifemindays` | Min Shelf Life Days | numeric(10,0) |  | yes |  | Minimum Shelf Life in days based on Product Instance Guarantee Date |
| `qualityrating` | Quality Rating | numeric |  |  |  | Method for rating vendors |
| `vendorproductno` | Partner Product Key | character varying(30) |  |  |  | Product Key of the Business Partner |
| `vendorcategory` | Partner Category | character varying(30) |  |  |  | Product Category of the Business Partner |
| `manufacturer` | Manufacturer | character varying(30) |  |  |  | Manufacturer of the Product |
| `ismanufacturer` | Is Manufacturer | character(1) |  | yes | `Y` yes, `N` no | Indicate role of this Business partner as Manufacturer; default `'N'::bpchar` |
| `c_bpartner_product_uu` | C_BPartner_Product_UU | character varying(36) |  |  |  | C_BPartner_Product_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `c_bpartner_product.c_bpartner_product_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bpartner_product.c_bpartner_product_ismanufacturer_check` | `ismanufacturer = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_bpartner_product.c_bpartner_id → c_bpartner.c_bpartner_id | CASCADE |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | c_bpartner_product.m_product_id → m_product.m_product_id | CASCADE |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_BPARTNER ||--o{ C_BPARTNER_PRODUCT : ""
  M_PRODUCT ||--o{ C_BPARTNER_PRODUCT : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 3 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base.process` | read, update |
| component | `org.adempiere.ui.zk` | read |
| routine | `c_invoice_linetax_v` | read |
| routine | `c_invoice_linetax_vt` | read |
| routine | `c_order_linetax_v` | read |
| routine | `c_order_linetax_vt` | read |

## Schema history

21 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VENDORCATEGORY | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VENDORPRODUCTNO | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_bpartner_product.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
