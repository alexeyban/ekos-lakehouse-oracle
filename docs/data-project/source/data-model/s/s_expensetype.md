---
title: "S_EXPENSETYPE"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.67e8ed
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# S_EXPENSETYPE

Area [S](../../../source/data-model/s/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_S_ExpenseType`, access level 3 - Client - Org.

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `s_expensetype_id` | Expense Type | numeric(10,0) | PK | yes |  | Expense report type |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `value` | Search Key | character varying(40) |  | yes |  | Search key for the record in the format required - must be unique |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `isinvoiced` | Invoiced | character(1) |  | yes | `Y` yes, `N` no | Is this invoiced?; default `'Y'::bpchar` |
| `c_uom_id` | UOM | numeric(10,0) | → [C_UOM](../../../source/data-model/c/c_uom.md) | yes |  | Unit of Measure |
| `m_product_category_id` | Product Category | numeric(10,0) | → [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) | yes |  | Category of a Product |
| `c_taxcategory_id` | Tax Category | numeric(10,0) | → [C_TAXCATEGORY](../../../source/data-model/c/c_taxcategory.md) | yes |  | Tax Category |
| `s_expensetype_uu` | S_ExpenseType_UU | character varying(36) |  |  |  | S_ExpenseType_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `s_expensetype.s_expensetype_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `s_expensetype.s_expensetype_isinvoiced_check` | `isinvoiced = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_TAXCATEGORY](../../../source/data-model/c/c_taxcategory.md) | s_expensetype.c_taxcategory_id → c_taxcategory.c_taxcategory_id | NO ACTION |
| [C_UOM](../../../source/data-model/c/c_uom.md) | s_expensetype.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) | s_expensetype.m_product_category_id → m_product_category.m_product_category_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_product.s_expensetype_id → s_expensetype.s_expensetype_id | NO ACTION |

```mermaid
erDiagram
  C_TAXCATEGORY ||--o{ S_EXPENSETYPE : ""
  C_UOM ||--o{ S_EXPENSETYPE : ""
  M_PRODUCT_CATEGORY ||--o{ S_EXPENSETYPE : ""
  S_EXPENSETYPE ||--o{ M_PRODUCT : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

24 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | S_EXPENSETYPE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.s_expensetype.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
