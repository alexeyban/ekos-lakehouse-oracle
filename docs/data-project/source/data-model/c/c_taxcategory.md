---
title: "C_TAXCATEGORY"
order: 178
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0acc5c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_TAXCATEGORY

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_TaxCategory`, access level 2 - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_taxcategory_id` | numeric(10,0) | PK | yes | Tax Category |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `commoditycode` | character varying(20) |  |  | Commodity Code |  |  |  |
| `isdefault` | character(1) |  | yes | Default |  |  |  |
| `c_taxcategory_uu` | character varying(36) |  |  | C_TaxCategory_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.c_taxcategory.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
