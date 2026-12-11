---
title: "C_ACCTSCHEMA"
order: 4
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.921ca9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_ACCTSCHEMA

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_AcctSchema`, access level 2 - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_acctschema_id` | numeric(10,0) | PK | yes | Accounting Schema |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `gaap` | character(2) |  | yes | GAAP |  |  |  |
| `isaccrual` | character(1) |  | yes | Accrual |  |  |  |
| `costingmethod` | character(1) |  | yes | Costing Method |  |  |  |
| `c_currency_id` | numeric(10,0) |  | yes | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `autoperiodcontrol` | character(1) |  | yes | Automatic Period Control |  |  |  |
| `c_period_id` | numeric(10,0) |  |  | Period | [C_PERIOD](../../../source/data-model/c/c_period.md) |  |  |
| `period_openhistory` | numeric(10,0) |  |  | History Days |  |  |  |
| `period_openfuture` | numeric(10,0) |  |  | Future Days |  |  |  |
| `separator` | character(1) |  | yes | Element Separator |  |  |  |
| `hasalias` | character(1) |  | yes | Use Account Alias |  |  |  |
| `hascombination` | character(1) |  | yes | Use Account Combination Control |  |  |  |
| `istradediscountposted` | character(1) |  | yes | Post Trade Discount |  |  |  |
| `isdiscountcorrectstax` | character(1) |  | yes | Correct tax for Discounts/Charges |  |  |  |
| `m_costtype_id` | numeric(10,0) |  |  | Cost Type | [M_COSTTYPE](../../../source/data-model/m/m_costtype.md) |  |  |
| `costinglevel` | character(1) |  | yes | Costing Level |  |  |  |
| `isadjustcogs` | character(1) |  | yes | Adjust COGS |  |  |  |
| `ad_orgonly_id` | numeric(10,0) |  |  | Only Organization |  |  |  |
| `ispostservices` | character(1) |  | yes | Post Services Separately |  |  |  |
| `isexplicitcostadjustment` | character(1) |  | yes | Explicit Cost Adjustment |  |  |  |
| `commitmenttype` | character(1) |  | yes | Commitment Type |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `taxcorrectiontype` | character(1) |  |  | Tax Correction |  |  |  |
| `isallownegativeposting` | character(1) |  |  | Allow Negative Posting |  |  |  |
| `ispostifclearingequal` | character(1) |  |  | Post if Clearing Equal |  |  |  |
| `c_acctschema_uu` | character varying(36) |  |  | C_AcctSchema_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_acctschema.c_acctschema_autoperiodcontrol_check` | `autoperiodcontrol = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_acctschema.c_acctschema_hasalias_check` | `hasalias = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_acctschema.c_acctschema_hascombination_check` | `hascombination = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_acctschema.c_acctschema_isaccrual_check` | `isaccrual = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_acctschema.c_acctschema_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_acctschema.c_acctschema_isallownegativeposting_check` | `isallownegativeposting = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_acctschema.c_acctschema_isdiscountcorrectstax_check` | `isdiscountcorrectstax = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_acctschema.c_acctschema_ispostifclearingequal_check` | `ispostifclearingequal = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_acctschema.c_acctschema_istradediscountposted_check` | `istradediscountposted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | c_acctschema.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_acctschema.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_acctschema.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_PERIOD](../../../source/data-model/c/c_period.md) | c_acctschema.c_period_id → c_period.c_period_id | NO ACTION |
| [M_COSTTYPE](../../../source/data-model/m/m_costtype.md) | c_acctschema.m_costtype_id → m_costtype.m_costtype_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENTINFO](../../../source/data-model/ad/ad_clientinfo.md) | ad_clientinfo.c_acctschema1_id → c_acctschema.c_acctschema_id | NO ACTION |
| [A_ASSET_ACCT](../../../source/data-model/a/a_asset_acct.md) | a_asset_acct.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [A_ASSET_CHANGE](../../../source/data-model/a/a_asset_change.md) | a_asset_change.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [A_ASSET_CHANGE_AMT](../../../source/data-model/a/a_asset_change_amt.md) | a_asset_change_amt.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [A_ASSET_GROUP_ACCT](../../../source/data-model/a/a_asset_group_acct.md) | a_asset_group_acct.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [A_ASSET_REVAL_ENTRY](../../../source/data-model/a/a_asset_reval_entry.md) | a_asset_reval_entry.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [A_ASSET_TRANSFER](../../../source/data-model/a/a_asset_transfer.md) | a_asset_transfer.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [A_DEPRECIATION_ENTRY](../../../source/data-model/a/a_depreciation_entry.md) | a_depreciation_entry.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [A_DEPRECIATION_EXP](../../../source/data-model/a/a_depreciation_exp.md) | a_depreciation_exp.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [A_DEPRECIATION_WORKFILE](../../../source/data-model/a/a_depreciation_workfile.md) | a_depreciation_workfile.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [A_FUNDINGMODE_ACCT](../../../source/data-model/a/a_fundingmode_acct.md) | a_fundingmode_acct.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [C_ACCTPROCESSOR](../../../source/data-model/c/c_acctprocessor.md) | c_acctprocessor.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [C_ACCTSCHEMA_DEFAULT](../../../source/data-model/c/c_acctschema_default.md) | c_acctschema_default.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [C_ACCTSCHEMA_ELEMENT](../../../source/data-model/c/c_acctschema_element.md) | c_acctschema_element.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [C_ACCTSCHEMA_GL](../../../source/data-model/c/c_acctschema_gl.md) | c_acctschema_gl.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [C_BANKACCOUNT_ACCT](../../../source/data-model/c/c_bankaccount_acct.md) | c_bankaccount_acct.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [C_BP_CUSTOMER_ACCT](../../../source/data-model/c/c_bp_customer_acct.md) | c_bp_customer_acct.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [C_BP_EMPLOYEE_ACCT](../../../source/data-model/c/c_bp_employee_acct.md) | c_bp_employee_acct.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [C_BP_GROUP_ACCT](../../../source/data-model/c/c_bp_group_acct.md) | c_bp_group_acct.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [C_BP_VENDOR_ACCT](../../../source/data-model/c/c_bp_vendor_acct.md) | c_bp_vendor_acct.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [C_CASHBOOK_ACCT](../../../source/data-model/c/c_cashbook_acct.md) | c_cashbook_acct.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [C_CHARGE_ACCT](../../../source/data-model/c/c_charge_acct.md) | c_charge_acct.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [C_CURRENCY_ACCT](../../../source/data-model/c/c_currency_acct.md) | c_currency_acct.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [C_INTERORG_ACCT](../../../source/data-model/c/c_interorg_acct.md) | c_interorg_acct.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [C_PROJECT_ACCT](../../../source/data-model/c/c_project_acct.md) | c_project_acct.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [C_REVENUERECOGNITION_PLAN](../../../source/data-model/c/c_revenuerecognition_plan.md) | c_revenuerecognition_plan.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [C_TAXDECLARATIONACCT](../../../source/data-model/c/c_taxdeclarationacct.md) | c_taxdeclarationacct.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [C_TAX_ACCT](../../../source/data-model/c/c_tax_acct.md) | c_tax_acct.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | c_validcombination.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [C_WITHHOLDING_ACCT](../../../source/data-model/c/c_withholding_acct.md) | c_withholding_acct.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [FACT_ACCT](../../../source/data-model/fact/fact_acct.md) | fact_acct.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [FACT_ACCT_SUMMARY](../../../source/data-model/fact/fact_acct_summary.md) | fact_acct_summary.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [GL_BUDGETCONTROL](../../../source/data-model/gl/gl_budgetcontrol.md) | gl_budgetcontrol.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [GL_DISTRIBUTION](../../../source/data-model/gl/gl_distribution.md) | gl_distribution.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [GL_FUND](../../../source/data-model/gl/gl_fund.md) | gl_fund.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [GL_JOURNAL](../../../source/data-model/gl/gl_journal.md) | gl_journal.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [GL_JOURNALGENERATOR](../../../source/data-model/gl/gl_journalgenerator.md) | gl_journalgenerator.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [HR_CONCEPT_ACCT](../../../source/data-model/hr/hr_concept_acct.md) | hr_concept_acct.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| `I_ASSET` | i_asset.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| `I_FAJOURNAL` | i_fajournal.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| `I_FIXEDASSET` | i_fixedasset.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| `I_GLJOURNAL` | i_gljournal.c_acctschema_id → c_acctschema.c_acctschema_id | SET NULL |
| [M_COST](../../../source/data-model/m/m_cost.md) | m_cost.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [M_COSTDETAIL](../../../source/data-model/m/m_costdetail.md) | m_costdetail.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [M_COSTQUEUE](../../../source/data-model/m/m_costqueue.md) | m_costqueue.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [M_PRODUCT_ACCT](../../../source/data-model/m/m_product_acct.md) | m_product_acct.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [M_PRODUCT_CATEGORY_ACCT](../../../source/data-model/m/m_product_category_acct.md) | m_product_category_acct.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [M_WAREHOUSE_ACCT](../../../source/data-model/m/m_warehouse_acct.md) | m_warehouse_acct.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [PA_RATIO](../../../source/data-model/pa/pa_ratio.md) | pa_ratio.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [PA_REPORT](../../../source/data-model/pa/pa_report.md) | pa_report.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [PP_ORDER_COST](../../../source/data-model/pp/pp_order_cost.md) | pp_order_cost.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ C_ACCTSCHEMA : ""
  AD_ORG ||--o{ C_ACCTSCHEMA : ""
  C_ACCTSCHEMA ||--o{ AD_CLIENTINFO : ""
  C_ACCTSCHEMA ||--o{ A_ASSET_ACCT : ""
  C_ACCTSCHEMA ||--o{ A_ASSET_CHANGE : ""
  C_ACCTSCHEMA ||--o{ A_ASSET_CHANGE_AMT : ""
  C_ACCTSCHEMA ||--o{ A_ASSET_GROUP_ACCT : ""
  C_ACCTSCHEMA ||--o{ A_ASSET_REVAL_ENTRY : ""
  C_ACCTSCHEMA ||--o{ A_ASSET_TRANSFER : ""
  C_ACCTSCHEMA ||--o{ A_DEPRECIATION_ENTRY : ""
  C_ACCTSCHEMA ||--o{ A_DEPRECIATION_EXP : ""
  C_ACCTSCHEMA ||--o{ A_DEPRECIATION_WORKFILE : ""
  C_ACCTSCHEMA ||--o{ A_FUNDINGMODE_ACCT : ""
  C_ACCTSCHEMA ||--o{ C_ACCTPROCESSOR : ""
  C_ACCTSCHEMA ||--o{ C_ACCTSCHEMA_DEFAULT : ""
  C_ACCTSCHEMA ||--o{ C_ACCTSCHEMA_ELEMENT : ""
  C_ACCTSCHEMA ||--o{ C_ACCTSCHEMA_GL : ""
  C_ACCTSCHEMA ||--o{ C_BANKACCOUNT_ACCT : ""
  C_ACCTSCHEMA ||--o{ C_BP_CUSTOMER_ACCT : ""
  C_ACCTSCHEMA ||--o{ C_BP_EMPLOYEE_ACCT : ""
  C_ACCTSCHEMA ||--o{ C_BP_GROUP_ACCT : ""
  C_ACCTSCHEMA ||--o{ C_BP_VENDOR_ACCT : ""
  C_ACCTSCHEMA ||--o{ C_CASHBOOK_ACCT : ""
  C_ACCTSCHEMA ||--o{ C_CHARGE_ACCT : ""
  C_ACCTSCHEMA ||--o{ C_CURRENCY_ACCT : ""
  C_ACCTSCHEMA ||--o{ C_INTERORG_ACCT : ""
  C_ACCTSCHEMA ||--o{ C_PROJECT_ACCT : ""
  C_CURRENCY ||--o{ C_ACCTSCHEMA : ""
  C_PERIOD ||--o{ C_ACCTSCHEMA : ""
```

27 more neighbour(s) not drawn.

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| routine | [IsMemberOfAcctSchema](../../../source/logic/ismemberofacctschema.md) | read |  |  |
| routine | [currencyBase](../../../source/logic/currencybase.md) | read |  |  |
| routine | [currencyConvertInvoice](../../../source/logic/currencyconvertinvoice.md) | read |  |  |
| routine | [currencyConvertPayment](../../../source/logic/currencyconvertpayment.md) | read |  |  |
| routine | [ismemberofacctschema](../../../source/logic/ismemberofacctschema.md) | read |  |  |
| routine | [paymentTermDiscount](../../../source/logic/paymenttermdiscount.md) | read |  |  |
| routine | [paymenttermDiscount](../../../source/logic/paymenttermdiscount.md) | read |  |  |
| routine | `rv_cost` | read |  |  |
| routine | `rv_costdetail` | read |  |  |
| routine | `rv_costsummary` | read |  |  |

## Schema history

32 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-09-24T18:18 | iD13 | `add_column` | StartDate | IDEMPIERE-6254 |
| 2024-09-24T18:18 | iD13 | `add_column` | EndDate | IDEMPIERE-6254 |
| 2024-09-24T18:18 | iD13 | `add_column` | EndDate | IDEMPIERE-6254 |
| 2024-09-24T18:18 | iD13 | `add_column` | StartDate | IDEMPIERE-6254 |
| 2024-09-03T14:11 | iD12 | `add_column` | BackDateDay | IDEMPIERE-6203 |
| 2024-09-03T14:11 | iD12 | `add_column` | BackDateDay | IDEMPIERE-6203 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.BackDateDay` | unexplained |
| `model_column_missing` | `columns.EndDate` | unexplained |
| `mandatory_but_nullable` | `columns.M_CostType_ID.nullable` | unexplained |
| `model_column_missing` | `columns.StartDate` | unexplained |
| `mandatory_but_nullable` | `columns.TaxCorrectionType.nullable` | unexplained |

## Notes

<!-- ekos:manual id="table.c_acctschema.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
