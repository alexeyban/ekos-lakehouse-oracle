---
title: "C_VALIDCOMBINATION"
order: 195
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.0a3f85
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_VALIDCOMBINATION

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_ValidCombination`, access level 2 - Client.

## Columns

29 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `c_validcombination_id` | Combination | numeric(10,0) | PK | yes | Valid Account Combination |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `alias` | Alias | character varying(40) |  |  | Defines an alternate method of indicating an account combination. |
| `combination` | Combination | character varying(60) |  |  | Unique combination of account elements |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `isfullyqualified` | Fully Qualified | character(1) |  | yes | This account is fully qualified; default `'Y'::bpchar` |
| `c_acctschema_id` | Accounting Schema | numeric(10,0) | → [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | yes | Rules for accounting |
| `account_id` | Account | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | yes | Account used |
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
| `c_subacct_id` | Sub Account | numeric(10,0) | → [C_SUBACCT](../../../source/data-model/c/c_subacct.md) |  | Sub account for Element Value |
| `userelement1_id` | User Column 1 | numeric(10,0) |  |  | User defined accounting Element |
| `userelement2_id` | User Column 2 | numeric(10,0) |  |  | User defined accounting Element |
| `c_validcombination_uu` | C_ValidCombination_UU | character varying(36) |  |  | C_ValidCombination_UU; default `NULL::character varying` |

values is given for 2 of 29 rows only: `isactive` (`Y` yes, `N` no); `isfullyqualified` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `c_validcombination.c_validcombination_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_validcombination.c_validcombination_isfullyqualified_check` | `isfullyqualified = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | c_validcombination.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_validcombination.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | c_validcombination.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | c_validcombination.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_validcombination.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | c_validcombination.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | c_validcombination.account_id → c_elementvalue.c_elementvalue_id | CASCADE |
| [C_LOCATION](../../../source/data-model/c/c_location.md) | c_validcombination.c_locfrom_id → c_location.c_location_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_validcombination.c_project_id → c_project.c_project_id | NO ACTION |
| [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) | c_validcombination.c_salesregion_id → c_salesregion.c_salesregion_id | NO ACTION |
| [C_SUBACCT](../../../source/data-model/c/c_subacct.md) | c_validcombination.c_subacct_id → c_subacct.c_subacct_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | c_validcombination.m_product_id → m_product.m_product_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [A_ASSET_ACCT](../../../source/data-model/a/a_asset_acct.md) | a_asset_acct.a_accumdepreciation_acct → c_validcombination.c_validcombination_id | NO ACTION |
| [A_ASSET_CHANGE](../../../source/data-model/a/a_asset_change.md) | a_asset_change.a_accumdepreciation_acct → c_validcombination.c_validcombination_id | NO ACTION |
| [A_ASSET_GROUP_ACCT](../../../source/data-model/a/a_asset_group_acct.md) | a_asset_group_acct.a_accumdepreciation_acct → c_validcombination.c_validcombination_id | NO ACTION |
| [A_ASSET_TRANSFER](../../../source/data-model/a/a_asset_transfer.md) | a_asset_transfer.a_accumdepreciation_acct → c_validcombination.c_validcombination_id | NO ACTION |
| [A_DEPRECIATION_EXP](../../../source/data-model/a/a_depreciation_exp.md) | a_depreciation_exp.a_account_number_acct → c_validcombination.c_validcombination_id | NO ACTION |
| [A_FUNDINGMODE_ACCT](../../../source/data-model/a/a_fundingmode_acct.md) | a_fundingmode_acct.a_fundingmode_acct → c_validcombination.c_validcombination_id | NO ACTION |
| [C_ACCTSCHEMA_DEFAULT](../../../source/data-model/c/c_acctschema_default.md) | c_acctschema_default.ch_revenue_acct → c_validcombination.c_validcombination_id | NO ACTION |
| [C_ACCTSCHEMA_GL](../../../source/data-model/c/c_acctschema_gl.md) | c_acctschema_gl.commitmentoffset_acct → c_validcombination.c_validcombination_id | NO ACTION |
| [C_BANKACCOUNT_ACCT](../../../source/data-model/c/c_bankaccount_acct.md) | c_bankaccount_acct.b_asset_acct → c_validcombination.c_validcombination_id | NO ACTION |
| [C_BP_CUSTOMER_ACCT](../../../source/data-model/c/c_bp_customer_acct.md) | c_bp_customer_acct.c_receivable_services_acct → c_validcombination.c_validcombination_id | NO ACTION |
| [C_BP_EMPLOYEE_ACCT](../../../source/data-model/c/c_bp_employee_acct.md) | c_bp_employee_acct.e_expense_acct → c_validcombination.c_validcombination_id | NO ACTION |
| [C_BP_GROUP_ACCT](../../../source/data-model/c/c_bp_group_acct.md) | c_bp_group_acct.c_receivable_services_acct → c_validcombination.c_validcombination_id | NO ACTION |
| [C_BP_VENDOR_ACCT](../../../source/data-model/c/c_bp_vendor_acct.md) | c_bp_vendor_acct.v_liability_acct → c_validcombination.c_validcombination_id | NO ACTION |
| [C_CASHBOOK_ACCT](../../../source/data-model/c/c_cashbook_acct.md) | c_cashbook_acct.cb_asset_acct → c_validcombination.c_validcombination_id | NO ACTION |
| [C_CHARGE_ACCT](../../../source/data-model/c/c_charge_acct.md) | c_charge_acct.ch_revenue_acct → c_validcombination.c_validcombination_id | NO ACTION |
| [C_CURRENCY_ACCT](../../../source/data-model/c/c_currency_acct.md) | c_currency_acct.realizedgain_acct → c_validcombination.c_validcombination_id | NO ACTION |
| [C_INTERORG_ACCT](../../../source/data-model/c/c_interorg_acct.md) | c_interorg_acct.intercompanyduefrom_acct → c_validcombination.c_validcombination_id | NO ACTION |
| [C_PROJECT_ACCT](../../../source/data-model/c/c_project_acct.md) | c_project_acct.pj_asset_acct → c_validcombination.c_validcombination_id | NO ACTION |
| [C_REVENUERECOGNITION_PLAN](../../../source/data-model/c/c_revenuerecognition_plan.md) | c_revenuerecognition_plan.p_revenue_acct → c_validcombination.c_validcombination_id | NO ACTION |
| [C_TAX_ACCT](../../../source/data-model/c/c_tax_acct.md) | c_tax_acct.t_credit_acct → c_validcombination.c_validcombination_id | NO ACTION |
| [C_WITHHOLDING_ACCT](../../../source/data-model/c/c_withholding_acct.md) | c_withholding_acct.withholding_acct → c_validcombination.c_validcombination_id | NO ACTION |
| [GL_JOURNALLINE](../../../source/data-model/gl/gl_journalline.md) | gl_journalline.alias_validcombination_id → c_validcombination.c_validcombination_id | NO ACTION |
| [HR_ATTRIBUTE](../../../source/data-model/hr/hr_attribute.md) | hr_attribute.hr_attribute_acct → c_validcombination.c_validcombination_id | NO ACTION |
| [HR_CONCEPT_ACCT](../../../source/data-model/hr/hr_concept_acct.md) | hr_concept_acct.hr_expense_acct → c_validcombination.c_validcombination_id | NO ACTION |
| [HR_CONCEPT_CATEGORY](../../../source/data-model/hr/hr_concept_category.md) | hr_concept_category.hr_concept_acct → c_validcombination.c_validcombination_id | NO ACTION |
| `I_ASSET` | i_asset.a_accumdepreciation_acct → c_validcombination.c_validcombination_id | NO ACTION |
| `I_FAJOURNAL` | i_fajournal.c_validcombination_id → c_validcombination.c_validcombination_id | NO ACTION |
| `I_GLJOURNAL` | i_gljournal.c_validcombination_id → c_validcombination.c_validcombination_id | SET NULL |
| [M_PRODUCT_ACCT](../../../source/data-model/m/m_product_acct.md) | m_product_acct.p_averagecostvariance_acct → c_validcombination.c_validcombination_id | NO ACTION |
| [M_PRODUCT_CATEGORY_ACCT](../../../source/data-model/m/m_product_category_acct.md) | m_product_category_acct.p_averagecostvariance_acct → c_validcombination.c_validcombination_id | NO ACTION |
| [M_WAREHOUSE_ACCT](../../../source/data-model/m/m_warehouse_acct.md) | m_warehouse_acct.w_differences_acct → c_validcombination.c_validcombination_id | NO ACTION |
| [TEST](../../../source/data-model/other/test.md) | test.account_acct → c_validcombination.c_validcombination_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ C_VALIDCOMBINATION : ""
  AD_ORG ||--o{ C_VALIDCOMBINATION : ""
  C_ACCTSCHEMA ||--o{ C_VALIDCOMBINATION : ""
  C_ACTIVITY ||--o{ C_VALIDCOMBINATION : ""
  C_BPARTNER ||--o{ C_VALIDCOMBINATION : ""
  C_CAMPAIGN ||--o{ C_VALIDCOMBINATION : ""
  C_ELEMENTVALUE ||--o{ C_VALIDCOMBINATION : ""
  C_LOCATION ||--o{ C_VALIDCOMBINATION : ""
  C_PROJECT ||--o{ C_VALIDCOMBINATION : ""
  C_SALESREGION ||--o{ C_VALIDCOMBINATION : ""
  C_VALIDCOMBINATION ||--o{ A_ASSET_ACCT : ""
  C_VALIDCOMBINATION ||--o{ A_ASSET_CHANGE : ""
  C_VALIDCOMBINATION ||--o{ A_ASSET_GROUP_ACCT : ""
  C_VALIDCOMBINATION ||--o{ A_ASSET_TRANSFER : ""
  C_VALIDCOMBINATION ||--o{ A_DEPRECIATION_EXP : ""
  C_VALIDCOMBINATION ||--o{ A_FUNDINGMODE_ACCT : ""
  C_VALIDCOMBINATION ||--o{ C_ACCTSCHEMA_DEFAULT : ""
  C_VALIDCOMBINATION ||--o{ C_ACCTSCHEMA_GL : ""
  C_VALIDCOMBINATION ||--o{ C_BANKACCOUNT_ACCT : ""
  C_VALIDCOMBINATION ||--o{ C_BP_CUSTOMER_ACCT : ""
  C_VALIDCOMBINATION ||--o{ C_BP_EMPLOYEE_ACCT : ""
  C_VALIDCOMBINATION ||--o{ C_BP_GROUP_ACCT : ""
  C_VALIDCOMBINATION ||--o{ C_BP_VENDOR_ACCT : ""
  C_VALIDCOMBINATION ||--o{ C_CASHBOOK_ACCT : ""
  C_VALIDCOMBINATION ||--o{ C_CHARGE_ACCT : ""
  C_VALIDCOMBINATION ||--o{ C_CURRENCY_ACCT : ""
  C_VALIDCOMBINATION ||--o{ C_INTERORG_ACCT : ""
  C_VALIDCOMBINATION ||--o{ C_PROJECT_ACCT : ""
  C_VALIDCOMBINATION ||--o{ C_REVENUERECOGNITION_PLAN : ""
```

15 more neighbour(s) not drawn.

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 4 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base.process` | read, update |
| component | `org.adempiere.base` | read |
| component | `org.adempiere.ui.zk` | read |
| routine | `gl_journalline_acct_v` | read |

## Schema history

46 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_validcombination.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
