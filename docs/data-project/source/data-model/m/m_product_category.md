---
title: "M_PRODUCT_CATEGORY"
order: 80
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.f7eef5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_PRODUCT_CATEGORY

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_Product_Category`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_product_category_id` | numeric(10,0) | PK | yes | Product Category |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `value` | character varying(40) |  | yes | Search Key |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `isdefault` | character(1) |  | yes | Default |  |  |  |
| `plannedmargin` | numeric |  | yes | Planned Margin % |  |  |  |
| `a_asset_group_id` | numeric(10,0) |  |  | Asset Group | [A_ASSET_GROUP](../../../source/data-model/a/a_asset_group.md) |  |  |
| `isselfservice` | character(1) |  | yes | Self-Service |  |  |  |
| `ad_printcolor_id` | numeric(10,0) |  |  | Print Color | [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) |  |  |
| `mmpolicy` | character(1) |  | yes | Material Policy |  |  |  |
| `m_product_category_parent_id` | numeric(10,0) |  |  | Parent Product Category | [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) |  |  |
| `m_product_category_uu` | character varying(36) |  |  | M_Product_Category_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `m_product_category.m_product_category_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) | m_product_category.ad_printcolor_id → ad_printcolor.ad_printcolor_id | NO ACTION |
| [A_ASSET_GROUP](../../../source/data-model/a/a_asset_group.md) | m_product_category.a_asset_group_id → a_asset_group.a_asset_group_id | NO ACTION |
| [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) | m_product_category.m_product_category_parent_id → m_product_category.m_product_category_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_COMMISSIONLINE](../../../source/data-model/c/c_commissionline.md) | c_commissionline.m_product_category_id → m_product_category.m_product_category_id | NO ACTION |
| [C_PROJECTLINE](../../../source/data-model/c/c_projectline.md) | c_projectline.m_product_category_id → m_product_category.m_product_category_id | NO ACTION |
| [C_RFQ_TOPICSUBSCRIBERONLY](../../../source/data-model/c/c_rfq_topicsubscriberonly.md) | c_rfq_topicsubscriberonly.m_product_category_id → m_product_category.m_product_category_id | NO ACTION |
| [C_TAXDEFINITION](../../../source/data-model/c/c_taxdefinition.md) | c_taxdefinition.m_product_category_id → m_product_category.m_product_category_id | NO ACTION |
| `I_PRODUCT` | i_product.m_product_category_id → m_product_category.m_product_category_id | SET NULL |
| [M_DISCOUNTSCHEMABREAK](../../../source/data-model/m/m_discountschemabreak.md) | m_discountschemabreak.m_product_category_id → m_product_category.m_product_category_id | NO ACTION |
| [M_DISCOUNTSCHEMALINE](../../../source/data-model/m/m_discountschemaline.md) | m_discountschemaline.m_product_category_id → m_product_category.m_product_category_id | NO ACTION |
| [M_PERPETUALINV](../../../source/data-model/m/m_perpetualinv.md) | m_perpetualinv.m_product_category_id → m_product_category.m_product_category_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_product.m_product_category_id → m_product_category.m_product_category_id | NO ACTION |
| [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) | m_product_category.m_product_category_parent_id → m_product_category.m_product_category_id | NO ACTION |
| [M_PRODUCT_CATEGORY_ACCT](../../../source/data-model/m/m_product_category_acct.md) | m_product_category_acct.m_product_category_id → m_product_category.m_product_category_id | CASCADE |
| [M_PRODUCT_CATEGORY_TRL](../../../source/data-model/m/m_product_category_trl.md) | m_product_category_trl.m_product_category_id → m_product_category.m_product_category_id | CASCADE |
| [PA_GOALRESTRICTION](../../../source/data-model/pa/pa_goalrestriction.md) | pa_goalrestriction.m_product_category_id → m_product_category.m_product_category_id | NO ACTION |
| [S_EXPENSETYPE](../../../source/data-model/s/s_expensetype.md) | s_expensetype.m_product_category_id → m_product_category.m_product_category_id | NO ACTION |
| [S_RESOURCETYPE](../../../source/data-model/s/s_resourcetype.md) | s_resourcetype.m_product_category_id → m_product_category.m_product_category_id | NO ACTION |
| [S_TRAINING](../../../source/data-model/s/s_training.md) | s_training.m_product_category_id → m_product_category.m_product_category_id | NO ACTION |

```mermaid
erDiagram
  AD_PRINTCOLOR ||--o{ M_PRODUCT_CATEGORY : ""
  A_ASSET_GROUP ||--o{ M_PRODUCT_CATEGORY : ""
  M_PRODUCT_CATEGORY ||--o{ C_COMMISSIONLINE : ""
  M_PRODUCT_CATEGORY ||--o{ C_PROJECTLINE : ""
  M_PRODUCT_CATEGORY ||--o{ C_RFQ_TOPICSUBSCRIBERONLY : ""
  M_PRODUCT_CATEGORY ||--o{ C_TAXDEFINITION : ""
  M_PRODUCT_CATEGORY ||--o{ I_PRODUCT : ""
  M_PRODUCT_CATEGORY ||--o{ M_DISCOUNTSCHEMABREAK : ""
  M_PRODUCT_CATEGORY ||--o{ M_DISCOUNTSCHEMALINE : ""
  M_PRODUCT_CATEGORY ||--o{ M_PERPETUALINV : ""
  M_PRODUCT_CATEGORY ||--o{ M_PRODUCT : ""
  M_PRODUCT_CATEGORY ||--o{ M_PRODUCT_CATEGORY : ""
  M_PRODUCT_CATEGORY ||--o{ M_PRODUCT_CATEGORY_ACCT : ""
  M_PRODUCT_CATEGORY ||--o{ M_PRODUCT_CATEGORY_TRL : ""
  M_PRODUCT_CATEGORY ||--o{ PA_GOALRESTRICTION : ""
  M_PRODUCT_CATEGORY ||--o{ S_EXPENSETYPE : ""
  M_PRODUCT_CATEGORY ||--o{ S_RESOURCETYPE : ""
  M_PRODUCT_CATEGORY ||--o{ S_TRAINING : ""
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
| component | `org.adempiere.base.process` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |
| routine | `rv_c_invoiceline` | read |  |  |
| routine | `rv_fact_adaxa` | read |  |  |

## Schema history

25 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `create_index` |  | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.m_product_category.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
