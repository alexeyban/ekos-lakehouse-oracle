---
title: "C_TAXDEFINITION"
order: 183
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.9d4c8a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_TAXDEFINITION

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_C_TaxDefinition`, access level 3 - Client - Org.

## Columns

29 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `validfrom` | Valid from | timestamp without time zone |  |  | Valid from including this date (first day) |
| `validto` | Valid to | timestamp without time zone |  |  | Valid to including this date (last day) |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `c_bp_group_id` | Business Partner Group | numeric(10,0) | → [C_BP_GROUP](../../../source/data-model/c/c_bp_group.md) |  | Business Partner Group |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  | Identifies a Business Partner |
| `c_taxbase_id` | Tax Base | numeric(10,0) | → [C_TAXBASE](../../../source/data-model/c/c_taxbase.md) |  | Tax Base |
| `c_taxcategory_id` | Tax Category | numeric(10,0) | → [C_TAXCATEGORY](../../../source/data-model/c/c_taxcategory.md) |  | Tax Category |
| `c_taxdefinition_id` | Tax Definition | numeric(10,0) | PK | yes | Tax Definition |
| `c_taxgroup_id` | Tax Group | numeric(10,0) | → [C_TAXGROUP](../../../source/data-model/c/c_taxgroup.md) |  | Tax Group |
| `c_taxtype_id` | Tax Type | numeric(10,0) | → [C_TAXTYPE](../../../source/data-model/c/c_taxtype.md) |  | Tax Type |
| `c_tax_id` | Tax | numeric(10,0) | → [C_TAX](../../../source/data-model/c/c_tax.md) |  | Tax identifier |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  | Comment or Hint |
| `isactive` | Active | character(1) |  | yes | The record is active in the system |
| `isinvoiced` | Invoiced | character(1) |  |  | Is this invoiced? |
| `m_product_category_id` | Product Category | numeric(10,0) | → [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) |  | Category of a Product |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  | Product, Service, Item |
| `maxtaxable` | Max Taxable | numeric(10,0) |  |  | Max Taxable |
| `mintaxable` | Min Taxable | numeric(10,0) |  |  | Min Taxable |
| `seqno` | Sequence | numeric(10,0) |  |  | Method of ordering records; lowest number comes first |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `value` | Search Key | character varying(40) |  | yes | Search key for the record in the format required - must be unique |
| `ad_orgtype_id` | Organization Type | numeric(10,0) | → [AD_ORGTYPE](../../../source/data-model/ad/ad_orgtype.md) |  | Organization Type |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `c_taxdefinition_uu` | C_TaxDefinition_UU | character varying(36) |  |  | C_TaxDefinition_UU; default `NULL::character varying` |

values is given for 2 of 29 rows only: `isactive` (`Y` yes, `N` no); `isinvoiced` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `c_taxdefinition.c_taxdefinition_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_taxdefinition.c_taxdefinition_isinvoiced_check` | `isinvoiced = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 10 rows).

| table | columns |
|---|---|
| [AD_ORGTYPE](../../../source/data-model/ad/ad_orgtype.md) | c_taxdefinition.ad_orgtype_id → ad_orgtype.ad_orgtype_id |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_taxdefinition.c_bpartner_id → c_bpartner.c_bpartner_id |
| [C_BP_GROUP](../../../source/data-model/c/c_bp_group.md) | c_taxdefinition.c_bp_group_id → c_bp_group.c_bp_group_id |
| [C_TAX](../../../source/data-model/c/c_tax.md) | c_taxdefinition.c_tax_id → c_tax.c_tax_id |
| [C_TAXBASE](../../../source/data-model/c/c_taxbase.md) | c_taxdefinition.c_taxbase_id → c_taxbase.c_taxbase_id |
| [C_TAXCATEGORY](../../../source/data-model/c/c_taxcategory.md) | c_taxdefinition.c_taxcategory_id → c_taxcategory.c_taxcategory_id |
| [C_TAXGROUP](../../../source/data-model/c/c_taxgroup.md) | c_taxdefinition.c_taxgroup_id → c_taxgroup.c_taxgroup_id |
| [C_TAXTYPE](../../../source/data-model/c/c_taxtype.md) | c_taxdefinition.c_taxtype_id → c_taxtype.c_taxtype_id |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | c_taxdefinition.m_product_id → m_product.m_product_id |
| [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) | c_taxdefinition.m_product_category_id → m_product_category.m_product_category_id |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_ORGTYPE ||--o{ C_TAXDEFINITION : ""
  C_BPARTNER ||--o{ C_TAXDEFINITION : ""
  C_BP_GROUP ||--o{ C_TAXDEFINITION : ""
  C_TAX ||--o{ C_TAXDEFINITION : ""
  C_TAXBASE ||--o{ C_TAXDEFINITION : ""
  C_TAXCATEGORY ||--o{ C_TAXDEFINITION : ""
  C_TAXGROUP ||--o{ C_TAXDEFINITION : ""
  C_TAXTYPE ||--o{ C_TAXDEFINITION : ""
  M_PRODUCT ||--o{ C_TAXDEFINITION : ""
  M_PRODUCT_CATEGORY ||--o{ C_TAXDEFINITION : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

49 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_taxdefinition.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
