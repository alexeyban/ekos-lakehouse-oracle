---
title: "A_ASSET_PRODUCT"
order: 17
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.90e54d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# A_ASSET_PRODUCT

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset_Product`, access level 3 - Client - Org.

## Columns

15 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `a_asset_product_id` | Asset Product | numeric(10,0) | PK | yes | Asset Product |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `a_asset_id` | Asset | numeric(10,0) | → [A_ASSET](../../../source/data-model/a/a_asset.md) | yes | Asset used internally or by customers |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) | yes | Product, Service, Item |
| `m_attributesetinstance_id` | Attribute Set Instance | numeric(10,0) | → [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | yes | Product Attribute Set Instance |
| `m_locator_id` | Locator | numeric(10,0) | → [M_LOCATOR](../../../source/data-model/m/m_locator.md) |  | Warehouse Locator; default `NULL::numeric` |
| `description` | Description | character varying(255) |  |  | Optional short description of the record; default `NULL::character varying` |
| `a_qty_current` | Current Qty | numeric |  | yes | Current Qty; default `(0)::numeric` |
| `a_asset_product_uu` | A_Asset_Product_UU | character varying(36) |  |  | A_Asset_Product_UU; default `NULL::character varying` |

values is given for 1 of 15 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `a_asset_product.a_asset_product_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_asset_product.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | a_asset_product.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_LOCATOR](../../../source/data-model/m/m_locator.md) | a_asset_product.m_locator_id → m_locator.m_locator_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | a_asset_product.m_product_id → m_product.m_product_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  A_ASSET ||--o{ A_ASSET_PRODUCT : ""
  M_ATTRIBUTESETINSTANCE ||--o{ A_ASSET_PRODUCT : ""
  M_LOCATOR ||--o{ A_ASSET_PRODUCT : ""
  M_PRODUCT ||--o{ A_ASSET_PRODUCT : ""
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

## Schema history

24 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_ASSET_PRODUCT_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.a_asset_product.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
