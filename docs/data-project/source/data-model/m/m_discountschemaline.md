---
title: "M_DISCOUNTSCHEMALINE"
order: 28
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.8ac309
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_DISCOUNTSCHEMALINE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_DiscountSchemaLine`, access level 3 - Client - Org.

## Columns

43 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `m_discountschemaline_id` | Discount Price List | numeric(10,0) | PK | yes |  | Line of the price list trade discount schema |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `m_discountschema_id` | Discount Schema | numeric(10,0) | → [M_DISCOUNTSCHEMA](../../../source/data-model/m/m_discountschema.md) | yes |  | Schema to calculate the trade discount percentage |
| `seqno` | Sequence | numeric(10,0) |  | yes |  | Method of ordering records; lowest number comes first |
| `m_product_category_id` | Product Category | numeric(10,0) | → [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) |  |  | Category of a Product |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  | Product, Service, Item |
| `conversiondate` | Conversion Date | timestamp without time zone |  | yes |  | Date for selecting conversion rate |
| `list_base` | List price Base | character(1) |  | yes | `F` Fixed Price, `L` List Price, `P` Product Cost, [2 more](#codes) | Price used as the basis for price list calculations |
| `list_addamt` | List price Surcharge Amount | numeric |  | yes |  | List Price Surcharge Amount; default `0` |
| `list_discount` | List price Discount % | numeric |  | yes |  | Discount from list price as a percentage |
| `list_rounding` | List price Rounding | character(1) |  | yes | `0` Whole Number .00, `5` Nickel .05, .10, .15, ..., `9` Ending in 9/5, [7 more](#codes) | Rounding rule for final list price |
| `list_minamt` | List price min Margin | numeric |  | yes |  | Minimum margin for a product; default `0` |
| `list_maxamt` | List price max Margin | numeric |  | yes |  | Maximum margin for a product; default `0` |
| `list_fixed` | Fixed List Price | numeric |  |  |  | Fixes List Price (not calculated); default `0` |
| `std_base` | Standard price Base | character(1) |  | yes | `F` Fixed Price, `L` List Price, `P` Product Cost, [2 more](#codes) | Base price for calculating new standard price |
| `std_addamt` | Standard price Surcharge Amount | numeric |  | yes |  | Amount added to a price as a surcharge; default `0` |
| `std_discount` | Standard price Discount % | numeric |  | yes |  | Discount percentage to subtract from base price |
| `std_rounding` | Standard price Rounding | character(1) |  | yes | `0` Whole Number .00, `5` Nickel .05, .10, .15, ..., `9` Ending in 9/5, [7 more](#codes) | Rounding rule for calculated price |
| `std_minamt` | Standard price min Margin | numeric |  | yes |  | Minimum margin allowed for a product; default `0` |
| `std_maxamt` | Standard max Margin | numeric |  | yes |  | Maximum margin allowed for a product; default `0` |
| `std_fixed` | Fixed Standard Price | numeric |  |  |  | Fixed Standard Price (not calculated); default `0` |
| `limit_base` | Limit price Base | character(1) |  | yes | `F` Fixed Price, `L` List Price, `P` Product Cost, [2 more](#codes) | Base price for calculation of the new price |
| `limit_addamt` | Limit price Surcharge Amount | numeric |  | yes |  | Amount added to the converted/copied price before multiplying; default `0` |
| `limit_discount` | Limit price Discount % | numeric |  | yes |  | Discount in percent to be subtracted from base, if negative it will be added to base price |
| `limit_rounding` | Limit price Rounding | character(1) |  | yes | `0` Whole Number .00, `5` Nickel .05, .10, .15, ..., `9` Ending in 9/5, [7 more](#codes) | Rounding of the final result |
| `limit_minamt` | Limit price min Margin | numeric |  | yes |  | Minimum difference to original limit price; ignored if zero; default `0` |
| `limit_maxamt` | Limit price max Margin | numeric |  | yes |  | Maximum difference to original limit price; ignored if zero; default `0` |
| `limit_fixed` | Fixed Limit Price | numeric |  |  |  | Fixed Limit Price (not calculated); default `0` |
| `c_conversiontype_id` | Currency Type | numeric(10,0) | → [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) | yes |  | Currency Conversion Rate Type |
| `classification` | Classification | character varying(12) |  |  |  | Classification for grouping |
| `group2` | Group2 | character varying(255) |  |  |  | Group2 |
| `group1` | Group1 | character varying(255) |  |  |  | Group1 |
| `m_discountschemaline_uu` | M_DiscountSchemaLine_UU | character varying(36) |  |  |  | M_DiscountSchemaLine_UU; default `NULL::character varying` |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record; default `NULL::character varying` |
| `isignoreiscurrentvendor` | Ignore Current Vendor Flag | character(1) |  | yes | `Y` yes, `N` no | take all PO prices into account; default `'N'::bpchar` |
| `vendorcategory` | Partner Category | character varying(30) |  |  |  | Product Category of the Business Partner; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `m_discountschemaline.m_discountschemaline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_discountschemaline.m_discountschemaline_isignoreiscurrentvendor_check` | `isignoreiscurrentvendor = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | m_discountschemaline.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) | m_discountschemaline.c_conversiontype_id → c_conversiontype.c_conversiontype_id | NO ACTION |
| [M_DISCOUNTSCHEMA](../../../source/data-model/m/m_discountschema.md) | m_discountschemaline.m_discountschema_id → m_discountschema.m_discountschema_id | CASCADE |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_discountschemaline.m_product_id → m_product.m_product_id | SET NULL |
| [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) | m_discountschemaline.m_product_category_id → m_product_category.m_product_category_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_BPARTNER ||--o{ M_DISCOUNTSCHEMALINE : ""
  C_CONVERSIONTYPE ||--o{ M_DISCOUNTSCHEMALINE : ""
  M_DISCOUNTSCHEMA ||--o{ M_DISCOUNTSCHEMALINE : ""
  M_PRODUCT ||--o{ M_DISCOUNTSCHEMALINE : ""
  M_PRODUCT_CATEGORY ||--o{ M_DISCOUNTSCHEMALINE : ""
```

## Codes

The values the application's code names for 6 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `LIMIT_BASE` | `F` | Fixed Price |
| `LIMIT_BASE` | `L` | List Price |
| `LIMIT_BASE` | `P` | Product Cost |
| `LIMIT_BASE` | `S` | Standard Price |
| `LIMIT_BASE` | `X` | Limit (PO) Price |
| `LIMIT_ROUNDING` | `0` | Whole Number .00 |
| `LIMIT_ROUNDING` | `5` | Nickel .05, .10, .15, ... |
| `LIMIT_ROUNDING` | `9` | Ending in 9/5 |
| `LIMIT_ROUNDING` | `C` | Currency Precision |
| `LIMIT_ROUNDING` | `D` | Dime .10, .20, .30, ... |
| `LIMIT_ROUNDING` | `N` | No Rounding |
| `LIMIT_ROUNDING` | `Q` | Quarter .25 .50 .75 |
| `LIMIT_ROUNDING` | `T` | Ten 10.00, 20.00, .. |
| `LIMIT_ROUNDING` | `h` | Hundred |
| `LIMIT_ROUNDING` | `t` | Thousand |
| `LIST_BASE` | `F` | Fixed Price |
| `LIST_BASE` | `L` | List Price |
| `LIST_BASE` | `P` | Product Cost |
| `LIST_BASE` | `S` | Standard Price |
| `LIST_BASE` | `X` | Limit (PO) Price |
| `LIST_ROUNDING` | `0` | Whole Number .00 |
| `LIST_ROUNDING` | `5` | Nickel .05, .10, .15, ... |
| `LIST_ROUNDING` | `9` | Ending in 9/5 |
| `LIST_ROUNDING` | `C` | Currency Precision |
| `LIST_ROUNDING` | `D` | Dime .10, .20, .30, ... |
| `LIST_ROUNDING` | `N` | No Rounding |
| `LIST_ROUNDING` | `Q` | Quarter .25 .50 .75 |
| `LIST_ROUNDING` | `T` | Ten 10.00, 20.00, .. |
| `LIST_ROUNDING` | `h` | Hundred |
| `LIST_ROUNDING` | `t` | Thousand |
| `STD_BASE` | `F` | Fixed Price |
| `STD_BASE` | `L` | List Price |
| `STD_BASE` | `P` | Product Cost |
| `STD_BASE` | `S` | Standard Price |
| `STD_BASE` | `X` | Limit (PO) Price |
| `STD_ROUNDING` | `0` | Whole Number .00 |
| `STD_ROUNDING` | `5` | Nickel .05, .10, .15, ... |
| `STD_ROUNDING` | `9` | Ending in 9/5 |
| `STD_ROUNDING` | `C` | Currency Precision |
| `STD_ROUNDING` | `D` | Dime .10, .20, .30, ... |
| `STD_ROUNDING` | `N` | No Rounding |
| `STD_ROUNDING` | `Q` | Quarter .25 .50 .75 |
| `STD_ROUNDING` | `T` | Ten 10.00, 20.00, .. |
| `STD_ROUNDING` | `h` | Hundred |
| `STD_ROUNDING` | `t` | Thousand |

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

31 change(s); the latest:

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
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-09-17T14:00 | i7.1z | `add_column` | VendorCategory | IDEMPIERE-4452 |
| 2020-09-17T14:00 | i7.1z | `add_column` | VendorCategory | IDEMPIERE-4452 |
| 2020-09-17T14:00 | i7.1z | `add_column` | IsIgnoreIsCurrentVendor | IDEMPIERE-4452 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_discountschemaline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
