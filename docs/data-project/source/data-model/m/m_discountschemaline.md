---
title: "M_DISCOUNTSCHEMALINE"
order: 28
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0081fc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_DISCOUNTSCHEMALINE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_DiscountSchemaLine`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_discountschemaline_id` | numeric(10,0) | PK | yes | Discount Price List |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `m_discountschema_id` | numeric(10,0) |  | yes | Discount Schema | [M_DISCOUNTSCHEMA](../../../source/data-model/m/m_discountschema.md) |  |  |
| `seqno` | numeric(10,0) |  | yes | Sequence |  |  |  |
| `m_product_category_id` | numeric(10,0) |  |  | Product Category | [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `m_product_id` | numeric(10,0) |  |  | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `conversiondate` | timestamp without time zone |  | yes | Conversion Date |  |  |  |
| `list_base` | character(1) |  | yes | List price Base |  |  |  |
| `list_addamt` | numeric |  | yes | List price Surcharge Amount |  |  |  |
| `list_discount` | numeric |  | yes | List price Discount % |  |  |  |
| `list_rounding` | character(1) |  | yes | List price Rounding |  |  |  |
| `list_minamt` | numeric |  | yes | List price min Margin |  |  |  |
| `list_maxamt` | numeric |  | yes | List price max Margin |  |  |  |
| `list_fixed` | numeric |  |  | Fixed List Price |  |  |  |
| `std_base` | character(1) |  | yes | Standard price Base |  |  |  |
| `std_addamt` | numeric |  | yes | Standard price Surcharge Amount |  |  |  |
| `std_discount` | numeric |  | yes | Standard price Discount % |  |  |  |
| `std_rounding` | character(1) |  | yes | Standard price Rounding |  |  |  |
| `std_minamt` | numeric |  | yes | Standard price min Margin |  |  |  |
| `std_maxamt` | numeric |  | yes | Standard max Margin |  |  |  |
| `std_fixed` | numeric |  |  | Fixed Standard Price |  |  |  |
| `limit_base` | character(1) |  | yes | Limit price Base |  |  |  |
| `limit_addamt` | numeric |  | yes | Limit price Surcharge Amount |  |  |  |
| `limit_discount` | numeric |  | yes | Limit price Discount % |  |  |  |
| `limit_rounding` | character(1) |  | yes | Limit price Rounding |  |  |  |
| `limit_minamt` | numeric |  | yes | Limit price min Margin |  |  |  |
| `limit_maxamt` | numeric |  | yes | Limit price max Margin |  |  |  |
| `limit_fixed` | numeric |  |  | Fixed Limit Price |  |  |  |
| `c_conversiontype_id` | numeric(10,0) |  | yes | Currency Type | [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) |  |  |
| `classification` | character varying(12) |  |  | Classification |  |  |  |
| `group2` | character varying(255) |  |  | Group2 |  |  |  |
| `group1` | character varying(255) |  |  | Group1 |  |  |  |
| `m_discountschemaline_uu` | character varying(36) |  |  | M_DiscountSchemaLine_UU |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `isignoreiscurrentvendor` | character(1) |  | yes | Ignore Current Vendor Flag |  |  |  |
| `vendorcategory` | character varying(30) |  |  | Partner Category |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.m_discountschemaline.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
