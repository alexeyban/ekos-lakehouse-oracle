---
title: "C_TAXDEFINITION"
order: 183
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.5bfa9f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_TAXDEFINITION

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_C_TaxDefinition`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `validfrom` | timestamp without time zone |  |  | Valid from |  |  |  |
| `validto` | timestamp without time zone |  |  | Valid to |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `c_bp_group_id` | numeric(10,0) |  |  | Business Partner Group | [C_BP_GROUP](../../../source/data-model/c/c_bp_group.md) |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `c_taxbase_id` | numeric(10,0) |  |  | Tax Base | [C_TAXBASE](../../../source/data-model/c/c_taxbase.md) |  |  |
| `c_taxcategory_id` | numeric(10,0) |  |  | Tax Category | [C_TAXCATEGORY](../../../source/data-model/c/c_taxcategory.md) |  |  |
| `c_taxdefinition_id` | numeric(10,0) | PK | yes | Tax Definition |  |  |  |
| `c_taxgroup_id` | numeric(10,0) |  |  | Tax Group | [C_TAXGROUP](../../../source/data-model/c/c_taxgroup.md) |  |  |
| `c_taxtype_id` | numeric(10,0) |  |  | Tax Type | [C_TAXTYPE](../../../source/data-model/c/c_taxtype.md) |  |  |
| `c_tax_id` | numeric(10,0) |  |  | Tax | [C_TAX](../../../source/data-model/c/c_tax.md) |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `isinvoiced` | character(1) |  |  | Invoiced |  |  |  |
| `m_product_category_id` | numeric(10,0) |  |  | Product Category | [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) |  |  |
| `m_product_id` | numeric(10,0) |  |  | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `maxtaxable` | numeric(10,0) |  |  | Max Taxable |  |  |  |
| `mintaxable` | numeric(10,0) |  |  | Min Taxable |  |  |  |
| `seqno` | numeric(10,0) |  |  | Sequence |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `value` | character varying(40) |  | yes | Search Key |  |  |  |
| `ad_orgtype_id` | numeric(10,0) |  |  | Organization Type | [AD_ORGTYPE](../../../source/data-model/ad/ad_orgtype.md) |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `c_taxdefinition_uu` | character varying(36) |  |  | C_TaxDefinition_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_taxdefinition.c_taxdefinition_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_taxdefinition.c_taxdefinition_isinvoiced_check` | `isinvoiced = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ORGTYPE](../../../source/data-model/ad/ad_orgtype.md) | c_taxdefinition.ad_orgtype_id → ad_orgtype.ad_orgtype_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_taxdefinition.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_BP_GROUP](../../../source/data-model/c/c_bp_group.md) | c_taxdefinition.c_bp_group_id → c_bp_group.c_bp_group_id | NO ACTION |
| [C_TAX](../../../source/data-model/c/c_tax.md) | c_taxdefinition.c_tax_id → c_tax.c_tax_id | NO ACTION |
| [C_TAXBASE](../../../source/data-model/c/c_taxbase.md) | c_taxdefinition.c_taxbase_id → c_taxbase.c_taxbase_id | NO ACTION |
| [C_TAXCATEGORY](../../../source/data-model/c/c_taxcategory.md) | c_taxdefinition.c_taxcategory_id → c_taxcategory.c_taxcategory_id | NO ACTION |
| [C_TAXGROUP](../../../source/data-model/c/c_taxgroup.md) | c_taxdefinition.c_taxgroup_id → c_taxgroup.c_taxgroup_id | NO ACTION |
| [C_TAXTYPE](../../../source/data-model/c/c_taxtype.md) | c_taxdefinition.c_taxtype_id → c_taxtype.c_taxtype_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | c_taxdefinition.m_product_id → m_product.m_product_id | NO ACTION |
| [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) | c_taxdefinition.m_product_category_id → m_product_category.m_product_category_id | NO ACTION |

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.c_taxdefinition.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
