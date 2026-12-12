---
title: "M_DISCOUNTSCHEMABREAK"
order: 27
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.9b6714
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_DISCOUNTSCHEMABREAK

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_DiscountSchemaBreak`, access level 3 - Client - Org.

## Columns

17 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `m_discountschemabreak_id` | Discount Schema Break | numeric(10,0) | PK | yes |  | Trade Discount Break |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `m_discountschema_id` | Discount Schema | numeric(10,0) | → [M_DISCOUNTSCHEMA](../../../source/data-model/m/m_discountschema.md) | yes |  | Schema to calculate the trade discount percentage |
| `seqno` | Sequence | numeric(10,0) |  | yes |  | Method of ordering records; lowest number comes first |
| `breakvalue` | Break Value | numeric |  | yes |  | Low Value of trade discount break level |
| `breakdiscount` | Break Discount % | numeric |  | yes |  | Trade Discount in Percent for the break level |
| `m_product_category_id` | Product Category | numeric(10,0) | → [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) |  |  | Category of a Product |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  | Product, Service, Item |
| `isbpartnerflatdiscount` | B.Partner Flat Discount | character(1) |  | yes | `Y` yes, `N` no | Use flat discount defined on Business Partner Level; default `'N'::bpchar` |
| `m_discountschemabreak_uu` | M_DiscountSchemaBreak_UU | character varying(36) |  |  |  | M_DiscountSchemaBreak_UU; default `NULL::character varying` |
| `fixedprice` | Fixed Price | numeric |  |  |  | Fixed Price for Product; default `0` |

## Check constraints

| name | expression |
|---|---|
| `m_discountschemabreak.m_discountschemabreak_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [M_DISCOUNTSCHEMA](../../../source/data-model/m/m_discountschema.md) | m_discountschemabreak.m_discountschema_id → m_discountschema.m_discountschema_id | CASCADE |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_discountschemabreak.m_product_id → m_product.m_product_id | NO ACTION |
| [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) | m_discountschemabreak.m_product_category_id → m_product_category.m_product_category_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  M_DISCOUNTSCHEMA ||--o{ M_DISCOUNTSCHEMABREAK : ""
  M_PRODUCT ||--o{ M_DISCOUNTSCHEMABREAK : ""
  M_PRODUCT_CATEGORY ||--o{ M_DISCOUNTSCHEMABREAK : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

13 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-04-28T03:37 | iD10 | `add_column` | FixedPrice | IDEMPIERE-5260 |
| 2022-04-28T03:37 | iD10 | `add_column` | FixedPrice | IDEMPIERE-5260 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_DISCOUNTSCHEMABREAK_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_discountschemabreak.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
