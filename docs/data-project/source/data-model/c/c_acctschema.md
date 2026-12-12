---
title: "C_ACCTSCHEMA"
order: 4
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.f1f854
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_ACCTSCHEMA

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_AcctSchema`, access level 2 - Client.

## Columns

35 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_acctschema_id` | Accounting Schema | numeric(10,0) | PK | yes |  | Rules for accounting |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `gaap` | GAAP | character(2) |  | yes | `DE` German HGB, `FR` French Accounting Standard, `UN` International GAAP, [2 more](#codes) | Generally Accepted Accounting Principles |
| `isaccrual` | Accrual | character(1) |  | yes | `Y` yes, `N` no | Indicates if Accrual or Cash Based accounting will be used; default `'Y'::bpchar` |
| `costingmethod` | Costing Method | character(1) |  | yes | `A` Average PO, `F` Fifo, `I` Average Invoice, [6 more](#codes) | Indicates how Costs will be calculated |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) | yes |  | The Currency for this record |
| `autoperiodcontrol` | Automatic Period Control | character(1) |  | yes | `Y` yes, `N` no | If selected, the periods are automatically opened and closed; default `'N'::bpchar` |
| `c_period_id` | Period | numeric(10,0) | → [C_PERIOD](../../../source/data-model/c/c_period.md) |  |  | Period of the Calendar |
| `period_openhistory` | History Days | numeric(10,0) |  |  |  | Number of days to be able to post in the past (based on system date) |
| `period_openfuture` | Future Days | numeric(10,0) |  |  |  | Number of days to be able to post to a future date (based on system date) |
| `separator` | Element Separator | character(1) |  | yes |  | Element Separator |
| `hasalias` | Use Account Alias | character(1) |  | yes | `Y` yes, `N` no | Ability to select (partial) account combinations by an Alias; default `'Y'::bpchar` |
| `hascombination` | Use Account Combination Control | character(1) |  | yes | `Y` yes, `N` no | Combination of account elements are checked; default `'Y'::bpchar` |
| `istradediscountposted` | Post Trade Discount | character(1) |  | yes | `Y` yes, `N` no | Generate postings for trade discounts; default `'N'::bpchar` |
| `isdiscountcorrectstax` | Correct tax for Discounts/Charges | character(1) |  | yes | `Y` yes, `N` no | Correct the tax for payment discount and charges; default `'N'::bpchar` |
| `m_costtype_id` | Cost Type | numeric(10,0) | → [M_COSTTYPE](../../../source/data-model/m/m_costtype.md) |  |  | Type of Cost (e.g. Current, Plan, Future) |
| `costinglevel` | Costing Level | character(1) |  | yes | `B` Batch/Lot, `C` Client, `O` Organization | The lowest level to accumulate Costing Information; default `'C'::bpchar` |
| `isadjustcogs` | Adjust COGS | character(1) |  | yes | `Y` yes, `N` no | Adjust Cost of Good Sold; default `'N'::bpchar` |
| `ad_orgonly_id` | Only Organization | numeric(10,0) |  |  |  | Create posting entries only for this organization |
| `ispostservices` | Post Services Separately | character(1) |  | yes | `Y` yes, `N` no | Differentiate between Services and Product Receivable/Payables; default `'N'::bpchar` |
| `isexplicitcostadjustment` | Explicit Cost Adjustment | character(1) |  | yes | `Y` yes, `N` no | Post the cost adjustment explicitly; default `'N'::bpchar` |
| `commitmenttype` | Commitment Type | character(1) |  | yes | `A` PO/SO Commitment &amp; Reservation, `B` PO Commitment &amp; Reservation, `C` PO Commitment only, [3 more](#codes) | Create Commitment and/or Reservations for Budget Control; default `'N'::bpchar` |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `taxcorrectiontype` | Tax Correction | character(1) |  |  | `B` Write-off and Discount, `D` Discount only, `N` None, [1 more](#codes) | Type of Tax Correction |
| `isallownegativeposting` | Allow Negative Posting | character(1) |  |  | `Y` yes, `N` no | Allow to post negative accounting values; default `'Y'::bpchar` |
| `ispostifclearingequal` | Post if Clearing Equal | character(1) |  |  | `Y` yes, `N` no | This flag controls if Adempiere must post when clearing (transit) and final accounts are the same; default `'Y'::bpchar` |
| `c_acctschema_uu` | C_AcctSchema_UU | character varying(36) |  |  |  | C_AcctSchema_UU; default `NULL::character varying` |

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

## Codes

The values the application's code names for 5 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `COMMITMENTTYPE` | `A` | PO/SO Commitment &amp; Reservation |
| `COMMITMENTTYPE` | `B` | PO Commitment &amp; Reservation |
| `COMMITMENTTYPE` | `C` | PO Commitment only |
| `COMMITMENTTYPE` | `N` | None |
| `COMMITMENTTYPE` | `O` | PO/SO Commitment |
| `COMMITMENTTYPE` | `S` | SO Commitment only |
| `COSTINGLEVEL` | `B` | Batch/Lot |
| `COSTINGLEVEL` | `C` | Client |
| `COSTINGLEVEL` | `O` | Organization |
| `COSTINGMETHOD` | `A` | Average PO |
| `COSTINGMETHOD` | `F` | Fifo |
| `COSTINGMETHOD` | `I` | Average Invoice |
| `COSTINGMETHOD` | `L` | Lifo |
| `COSTINGMETHOD` | `S` | Standard Costing |
| `COSTINGMETHOD` | `U` | User Defined |
| `COSTINGMETHOD` | `i` | Last Invoice |
| `COSTINGMETHOD` | `p` | Last PO Price |
| `COSTINGMETHOD` | `x` | _ |
| `GAAP` | `DE` | German HGB |
| `GAAP` | `FR` | French Accounting Standard |
| `GAAP` | `UN` | International GAAP |
| `GAAP` | `US` | US GAAP |
| `GAAP` | `XX` | Custom Accounting Rules |
| `TAXCORRECTIONTYPE` | `B` | Write-off and Discount |
| `TAXCORRECTIONTYPE` | `D` | Discount only |
| `TAXCORRECTIONTYPE` | `N` | None |
| `TAXCORRECTIONTYPE` | `W` | Write-off only |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

declared: read (all 12 rows).

| actor | name |
|---|---|
| component | `org.adempiere.base` |
| component | `org.adempiere.base.process` |
| routine | [IsMemberOfAcctSchema](../../../source/logic/ismemberofacctschema.md) |
| routine | [currencyBase](../../../source/logic/currencybase.md) |
| routine | [currencyConvertInvoice](../../../source/logic/currencyconvertinvoice.md) |
| routine | [currencyConvertPayment](../../../source/logic/currencyconvertpayment.md) |
| routine | [ismemberofacctschema](../../../source/logic/ismemberofacctschema.md) |
| routine | [paymentTermDiscount](../../../source/logic/paymenttermdiscount.md) |
| routine | [paymenttermDiscount](../../../source/logic/paymenttermdiscount.md) |
| routine | `rv_cost` |
| routine | `rv_costdetail` |
| routine | `rv_costsummary` |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_acctschema.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
