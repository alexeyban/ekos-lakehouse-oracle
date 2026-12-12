---
title: "FACT_ACCT"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.81e2e8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# FACT_ACCT

Area [FACT](../../../source/data-model/fact/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_Fact_Acct`, access level 3 - Client - Org.

## Columns

47 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `fact_acct_id` | Accounting Fact | numeric(10,0) | PK | yes | Accounting Fact |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `c_acctschema_id` | Accounting Schema | numeric(10,0) | → [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | yes | Rules for accounting |
| `account_id` | Account | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | yes | Account used |
| `datetrx` | Transaction Date | timestamp without time zone |  | yes | Transaction Date |
| `dateacct` | Account Date | timestamp without time zone |  | yes | Accounting Date |
| `c_period_id` | Period | numeric(10,0) | → [C_PERIOD](../../../source/data-model/c/c_period.md) |  | Period of the Calendar |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) | yes | Database Table information |
| `record_id` | Record ID | numeric(10,0) |  | yes | Direct internal record ID |
| `line_id` | Line ID | numeric(10,0) |  |  | Transaction line ID (internal) |
| `gl_category_id` | GL Category | numeric(10,0) | → [GL_CATEGORY](../../../source/data-model/gl/gl_category.md) |  | General Ledger Category |
| `gl_budget_id` | Budget | numeric(10,0) | → [GL_BUDGET](../../../source/data-model/gl/gl_budget.md) |  | General Ledger Budget |
| `c_tax_id` | Tax | numeric(10,0) | → [C_TAX](../../../source/data-model/c/c_tax.md) |  | Tax identifier |
| `m_locator_id` | Locator | numeric(10,0) | → [M_LOCATOR](../../../source/data-model/m/m_locator.md) |  | Warehouse Locator |
| `postingtype` | Posting Type | character(1) |  | yes | The type of posted amount for the transaction |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) | yes | The Currency for this record |
| `amtsourcedr` | Source Debit | numeric |  | yes | Source Debit Amount; default `0` |
| `amtsourcecr` | Source Credit | numeric |  | yes | Source Credit Amount; default `0` |
| `amtacctdr` | Accounted Debit | numeric |  | yes | Accounted Debit Amount; default `0` |
| `amtacctcr` | Accounted Credit | numeric |  | yes | Accounted Credit Amount; default `0` |
| `c_uom_id` | UOM | numeric(10,0) | → [C_UOM](../../../source/data-model/c/c_uom.md) |  | Unit of Measure |
| `qty` | Quantity | numeric |  |  | Quantity; default `0` |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  | Product, Service, Item |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  | Identifies a Business Partner |
| `ad_orgtrx_id` | Trx Organization | numeric(10,0) |  |  | Performing or initiating organization |
| `c_locfrom_id` | Location From | numeric(10,0) | → [C_LOCATION](../../../source/data-model/c/c_location.md) |  | Location that inventory was moved from |
| `c_locto_id` | Location To | numeric(10,0) | → [C_LOCATION](../../../source/data-model/c/c_location.md) (code) |  | Location that inventory was moved to |
| `c_salesregion_id` | Sales Region | numeric(10,0) | → [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) |  | Sales coverage region |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  | Financial Project |
| `c_campaign_id` | Campaign | numeric(10,0) | → [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  | Marketing Campaign |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  | Business Activity |
| `user1_id` | User Element List 1 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) (code) |  | User defined list element #1 |
| `user2_id` | User Element List 2 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) (code) |  | User defined list element #2 |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `a_asset_id` | Asset | numeric(10,0) | → [A_ASSET](../../../source/data-model/a/a_asset.md) |  | Asset used internally or by customers |
| `c_subacct_id` | Sub Account | numeric(10,0) | → [C_SUBACCT](../../../source/data-model/c/c_subacct.md) |  | Sub account for Element Value |
| `userelement1_id` | User Column 1 | numeric(10,0) |  |  | User defined accounting Element |
| `userelement2_id` | User Column 2 | numeric(10,0) |  |  | User defined accounting Element |
| `c_projectphase_id` | Project Phase | numeric(10,0) | → [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) |  | Phase of a Project |
| `c_projecttask_id` | Project Task | numeric(10,0) | → [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) |  | Actual Project Task in a Phase |
| `fact_acct_uu` | Fact_Acct_UU | character varying(36) |  |  | Fact_Acct_UU; default `NULL::character varying` |

values is given for 2 of 47 rows only: `isactive` (`Y` yes, `N` no); `postingtype` (`A` Actual, `B` Budget, `E` Commitment, [2 more](#codes)).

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

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `POSTINGTYPE` | `A` | Actual |
| `POSTINGTYPE` | `B` | Budget |
| `POSTINGTYPE` | `E` | Commitment |
| `POSTINGTYPE` | `R` | Reservation |
| `POSTINGTYPE` | `S` | Statistical |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_app, deleted_by_cascade**
- change log: **unknown**
- evidence: 9 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, delete |
| component | `org.adempiere.base.process` | read, update, delete |
| routine | [Fact_Acct_Balance_Update](../../../source/logic/fact_acct_balance_update.md) | read |
| routine | `fact_acct_balance` | read |
| routine | `rv_fact_acct` | read |
| routine | `rv_fact_acct_day` | read |
| routine | `rv_fact_acct_period` | read |
| routine | `rv_fact_adaxa` | read |
| routine | `rv_projectlineissue` | read |
| routine | `t_invoicegl_v` | read |
| routine | `t_invoicegl_vt` | read |

## Schema history

99 change(s); the latest:

release: iD13 (all 15 rows).

tickets: IDEMPIERE-5598 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2024-05-14T13:59 | `add_column` | CustomFieldText2 |
| 2024-05-14T13:59 | `add_column` | C_Charge_ID |
| 2024-05-14T13:59 | `add_column` | CustomFieldText3 |
| 2024-05-14T13:59 | `add_column` | M_AttributeSetInstance_ID |
| 2024-05-14T13:59 | `add_column` | CustomFieldText3 |
| 2024-05-14T13:59 | `add_column` | C_Department_ID |
| 2024-05-14T13:59 | `add_constraint` |  |
| 2024-05-14T13:59 | `add_constraint` |  |
| 2024-05-14T13:59 | `add_constraint` |  |
| 2024-05-14T13:59 | `add_column` | C_Employee_ID |
| 2024-05-14T13:59 | `add_constraint` |  |
| 2024-05-14T13:59 | `add_column` | C_Charge_ID |
| 2024-05-14T13:59 | `add_constraint` |  |
| 2024-05-14T13:59 | `add_constraint` |  |
| 2024-05-14T13:59 | `add_column` | M_Warehouse_ID |

## Open conflicts

explanation: unexplained (all 12 rows).

| type | attribute |
|---|---|
| `model_column_missing` | `columns.C_Charge_ID` |
| `model_column_missing` | `columns.C_CostCenter_ID` |
| `model_column_missing` | `columns.C_Department_ID` |
| `model_column_missing` | `columns.C_Employee_ID` |
| `mandatory_but_nullable` | `columns.C_Period_ID.nullable` |
| `model_column_missing` | `columns.CustomFieldText1` |
| `model_column_missing` | `columns.CustomFieldText2` |
| `model_column_missing` | `columns.CustomFieldText3` |
| `model_column_missing` | `columns.CustomFieldText4` |
| `mandatory_but_nullable` | `columns.GL_Category_ID.nullable` |
| `model_column_missing` | `columns.M_AttributeSetInstance_ID` |
| `model_column_missing` | `columns.M_Warehouse_ID` |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.fact_acct.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
