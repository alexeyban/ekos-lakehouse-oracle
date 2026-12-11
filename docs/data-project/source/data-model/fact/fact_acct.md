---
title: "FACT_ACCT"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.436390
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# FACT_ACCT

Area [FACT](../../../source/data-model/fact/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_Fact_Acct`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `fact_acct_id` | numeric(10,0) | PK | yes | Accounting Fact |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_acctschema_id` | numeric(10,0) |  | yes | Accounting Schema | [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) |  |  |
| `account_id` | numeric(10,0) |  | yes | Account |  |  |  |
| `datetrx` | timestamp without time zone |  | yes | Transaction Date |  |  |  |
| `dateacct` | timestamp without time zone |  | yes | Account Date |  |  |  |
| `c_period_id` | numeric(10,0) |  |  | Period | [C_PERIOD](../../../source/data-model/c/c_period.md) |  |  |
| `ad_table_id` | numeric(10,0) |  | yes | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `record_id` | numeric(10,0) |  | yes | Record ID |  |  |  |
| `line_id` | numeric(10,0) |  |  | Line ID |  |  |  |
| `gl_category_id` | numeric(10,0) |  |  | GL Category | [GL_CATEGORY](../../../source/data-model/gl/gl_category.md) |  |  |
| `gl_budget_id` | numeric(10,0) |  |  | Budget | [GL_BUDGET](../../../source/data-model/gl/gl_budget.md) |  |  |
| `c_tax_id` | numeric(10,0) |  |  | Tax | [C_TAX](../../../source/data-model/c/c_tax.md) |  |  |
| `m_locator_id` | numeric(10,0) |  |  | Locator | [M_LOCATOR](../../../source/data-model/m/m_locator.md) |  |  |
| `postingtype` | character(1) |  | yes | Posting Type |  |  |  |
| `c_currency_id` | numeric(10,0) |  | yes | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `amtsourcedr` | numeric |  | yes | Source Debit |  |  |  |
| `amtsourcecr` | numeric |  | yes | Source Credit |  |  |  |
| `amtacctdr` | numeric |  | yes | Accounted Debit |  |  |  |
| `amtacctcr` | numeric |  | yes | Accounted Credit |  |  |  |
| `c_uom_id` | numeric(10,0) |  |  | UOM | [C_UOM](../../../source/data-model/c/c_uom.md) |  |  |
| `qty` | numeric |  |  | Quantity |  |  |  |
| `m_product_id` | numeric(10,0) |  |  | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `ad_orgtrx_id` | numeric(10,0) |  |  | Trx Organization |  |  |  |
| `c_locfrom_id` | numeric(10,0) |  |  | Location From | [C_LOCATION](../../../source/data-model/c/c_location.md) |  |  |
| `c_locto_id` | numeric(10,0) |  |  | Location To | [C_LOCATION](../../../source/data-model/c/c_location.md) |  |  |
| `c_salesregion_id` | numeric(10,0) |  |  | Sales Region | [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) |  |  |
| `c_project_id` | numeric(10,0) |  |  | Project | [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  |
| `c_campaign_id` | numeric(10,0) |  |  | Campaign | [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  |
| `c_activity_id` | numeric(10,0) |  |  | Activity | [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  |
| `user1_id` | numeric(10,0) |  |  | User Element List 1 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `user2_id` | numeric(10,0) |  |  | User Element List 2 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `a_asset_id` | numeric(10,0) |  |  | Asset |  |  |  |
| `c_subacct_id` | numeric(10,0) |  |  | Sub Account | [C_SUBACCT](../../../source/data-model/c/c_subacct.md) |  |  |
| `userelement1_id` | numeric(10,0) |  |  | User Column 1 |  |  |  |
| `userelement2_id` | numeric(10,0) |  |  | User Column 2 |  |  |  |
| `c_projectphase_id` | numeric(10,0) |  |  | Project Phase | [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) |  |  |
| `c_projecttask_id` | numeric(10,0) |  |  | Project Task | [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) |  |  |
| `fact_acct_uu` | character varying(36) |  |  | Fact_Acct_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `fact_acct.fact_acct_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | fact_acct.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | fact_acct.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | fact_acct.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [A_ASSET](../../../source/data-model/a/a_asset.md) | fact_acct.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | fact_acct.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | fact_acct.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | fact_acct.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | fact_acct.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | fact_acct.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | fact_acct.account_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_LOCATION](../../../source/data-model/c/c_location.md) | fact_acct.c_locfrom_id → c_location.c_location_id | NO ACTION |
| [C_PERIOD](../../../source/data-model/c/c_period.md) | fact_acct.c_period_id → c_period.c_period_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | fact_acct.c_project_id → c_project.c_project_id | NO ACTION |
| [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) | fact_acct.c_projectphase_id → c_projectphase.c_projectphase_id | SET NULL |
| [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) | fact_acct.c_projecttask_id → c_projecttask.c_projecttask_id | SET NULL |
| [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) | fact_acct.c_salesregion_id → c_salesregion.c_salesregion_id | NO ACTION |
| [C_SUBACCT](../../../source/data-model/c/c_subacct.md) | fact_acct.c_subacct_id → c_subacct.c_subacct_id | NO ACTION |
| [C_TAX](../../../source/data-model/c/c_tax.md) | fact_acct.c_tax_id → c_tax.c_tax_id | NO ACTION |
| [C_UOM](../../../source/data-model/c/c_uom.md) | fact_acct.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [GL_BUDGET](../../../source/data-model/gl/gl_budget.md) | fact_acct.gl_budget_id → gl_budget.gl_budget_id | NO ACTION |
| [GL_CATEGORY](../../../source/data-model/gl/gl_category.md) | fact_acct.gl_category_id → gl_category.gl_category_id | NO ACTION |
| [M_LOCATOR](../../../source/data-model/m/m_locator.md) | fact_acct.m_locator_id → m_locator.m_locator_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | fact_acct.m_product_id → m_product.m_product_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_TAXDECLARATIONACCT](../../../source/data-model/c/c_taxdeclarationacct.md) | c_taxdeclarationacct.fact_acct_id → fact_acct.fact_acct_id | CASCADE |
| [FACT_RECONCILIATION](../../../source/data-model/fact/fact_reconciliation.md) | fact_reconciliation.fact_acct_id → fact_acct.fact_acct_id | NO ACTION |
| `T_INVOICEGL` | t_invoicegl.fact_acct_id → fact_acct.fact_acct_id | CASCADE |

```mermaid
erDiagram
  AD_CLIENT ||--o{ FACT_ACCT : ""
  AD_ORG ||--o{ FACT_ACCT : ""
  AD_TABLE ||--o{ FACT_ACCT : ""
  A_ASSET ||--o{ FACT_ACCT : ""
  C_ACCTSCHEMA ||--o{ FACT_ACCT : ""
  C_ACTIVITY ||--o{ FACT_ACCT : ""
  C_BPARTNER ||--o{ FACT_ACCT : ""
  C_CAMPAIGN ||--o{ FACT_ACCT : ""
  C_CURRENCY ||--o{ FACT_ACCT : ""
  C_ELEMENTVALUE ||--o{ FACT_ACCT : ""
  C_LOCATION ||--o{ FACT_ACCT : ""
  C_PERIOD ||--o{ FACT_ACCT : ""
  C_PROJECT ||--o{ FACT_ACCT : ""
  C_PROJECTPHASE ||--o{ FACT_ACCT : ""
  C_PROJECTTASK ||--o{ FACT_ACCT : ""
  C_SALESREGION ||--o{ FACT_ACCT : ""
  C_SUBACCT ||--o{ FACT_ACCT : ""
  C_TAX ||--o{ FACT_ACCT : ""
  C_UOM ||--o{ FACT_ACCT : ""
  FACT_ACCT ||--o{ C_TAXDECLARATIONACCT : ""
  FACT_ACCT ||--o{ FACT_RECONCILIATION : ""
  FACT_ACCT ||--o{ T_INVOICEGL : ""
  GL_BUDGET ||--o{ FACT_ACCT : ""
  GL_CATEGORY ||--o{ FACT_ACCT : ""
  M_LOCATOR ||--o{ FACT_ACCT : ""
  M_PRODUCT ||--o{ FACT_ACCT : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_app, deleted_by_cascade**
- change log: **unknown**
- evidence: 9 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, delete |  |  |
| component | `org.adempiere.base.process` | read, update, delete |  |  |
| routine | [Fact_Acct_Balance_Update](../../../source/logic/fact_acct_balance_update.md) | read |  |  |
| routine | `fact_acct_balance` | read |  |  |
| routine | `rv_fact_acct` | read |  |  |
| routine | `rv_fact_acct_day` | read |  |  |
| routine | `rv_fact_acct_period` | read |  |  |
| routine | `rv_fact_adaxa` | read |  |  |
| routine | `rv_projectlineissue` | read |  |  |
| routine | `t_invoicegl_v` | read |  |  |
| routine | `t_invoicegl_vt` | read |  |  |

## Schema history

99 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-05-14T13:59 | iD13 | `add_column` | CustomFieldText2 | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Charge_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | CustomFieldText3 | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | M_AttributeSetInstance_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | CustomFieldText3 | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Employee_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Charge_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | M_Warehouse_ID | IDEMPIERE-5598 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.C_Charge_ID` | unexplained |
| `model_column_missing` | `columns.C_CostCenter_ID` | unexplained |
| `model_column_missing` | `columns.C_Department_ID` | unexplained |
| `model_column_missing` | `columns.C_Employee_ID` | unexplained |
| `mandatory_but_nullable` | `columns.C_Period_ID.nullable` | unexplained |
| `model_column_missing` | `columns.CustomFieldText1` | unexplained |
| `model_column_missing` | `columns.CustomFieldText2` | unexplained |
| `model_column_missing` | `columns.CustomFieldText3` | unexplained |
| `model_column_missing` | `columns.CustomFieldText4` | unexplained |
| `mandatory_but_nullable` | `columns.GL_Category_ID.nullable` | unexplained |
| `model_column_missing` | `columns.M_AttributeSetInstance_ID` | unexplained |
| `model_column_missing` | `columns.M_Warehouse_ID` | unexplained |

## Notes

<!-- ekos:manual id="table.fact_acct.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
