---
title: "C_TAXCATEGORY"
order: 178
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.409784
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_TAXCATEGORY

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_TaxCategory`, access level 2 - Client.

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `c_taxcategory_id` | Tax Category | numeric(10,0) | yes |  | Tax Category |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `commoditycode` | Commodity Code | character varying(20) |  |  | Commodity code used for tax calculation |
| `isdefault` | Default | character(1) | yes | `Y` yes, `N` no | Default value; default `'N'::bpchar` |
| `c_taxcategory_uu` | C_TaxCategory_UU | character varying(36) |  |  | C_TaxCategory_UU; default `NULL::character varying` |

key is given for 1 of 13 rows only: `c_taxcategory_id` (PK).

## Check constraints

| name | expression |
|---|---|
| `c_taxcategory.c_taxcategory_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | c_charge.c_taxcategory_id → c_taxcategory.c_taxcategory_id | NO ACTION |
| [C_TAX](../../../source/data-model/c/c_tax.md) | c_tax.c_taxcategory_id → c_taxcategory.c_taxcategory_id | CASCADE |
| [C_TAXCATEGORY_TRL](../../../source/data-model/c/c_taxcategory_trl.md) | c_taxcategory_trl.c_taxcategory_id → c_taxcategory.c_taxcategory_id | CASCADE |
| [C_TAXDEFINITION](../../../source/data-model/c/c_taxdefinition.md) | c_taxdefinition.c_taxcategory_id → c_taxcategory.c_taxcategory_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_product.c_taxcategory_id → c_taxcategory.c_taxcategory_id | NO ACTION |
| [S_EXPENSETYPE](../../../source/data-model/s/s_expensetype.md) | s_expensetype.c_taxcategory_id → c_taxcategory.c_taxcategory_id | NO ACTION |
| [S_RESOURCETYPE](../../../source/data-model/s/s_resourcetype.md) | s_resourcetype.c_taxcategory_id → c_taxcategory.c_taxcategory_id | NO ACTION |
| [S_TRAINING](../../../source/data-model/s/s_training.md) | s_training.c_taxcategory_id → c_taxcategory.c_taxcategory_id | NO ACTION |

```mermaid
erDiagram
  C_TAXCATEGORY ||--o{ C_CHARGE : ""
  C_TAXCATEGORY ||--o{ C_TAX : ""
  C_TAXCATEGORY ||--o{ C_TAXCATEGORY_TRL : ""
  C_TAXCATEGORY ||--o{ C_TAXDEFINITION : ""
  C_TAXCATEGORY ||--o{ M_PRODUCT : ""
  C_TAXCATEGORY ||--o{ S_EXPENSETYPE : ""
  C_TAXCATEGORY ||--o{ S_RESOURCETYPE : ""
  C_TAXCATEGORY ||--o{ S_TRAINING : ""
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
| component | `org.adempiere.base` | read, insert |  |  |
| component | `org.adempiere.ui` | read |  |  |

## Schema history

17 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_TAXCATEGORY_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | COMMODITYCODE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `create_index` |  | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_taxcategory.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
