---
title: "C_CURRENCY"
order: 68
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.90a4e6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_CURRENCY

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Currency`, access level 6 - System - Client.

## Columns

19 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_currency_id` | Currency | numeric(10,0) | PK | yes |  | The Currency for this record |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `iso_code` | ISO Currency Code | character(3) |  | yes |  | Three letter ISO 4217 Code of the Currency |
| `cursymbol` | Symbol | character varying(10) |  |  |  | Symbol of the currency (opt used for printing only) |
| `description` | Description | character varying(255) |  | yes |  | Optional short description of the record |
| `stdprecision` | Standard Precision | numeric(10,0) |  | yes |  | Rule for rounding  calculated amounts |
| `costingprecision` | Costing Precision | numeric(10,0) |  | yes |  | Rounding used costing calculations |
| `iseuro` | The Euro Currency | character(1) |  | yes | `Y` yes, `N` no | This currency is the Euro; default `'N'::bpchar` |
| `isemumember` | EMU Member | character(1) |  | yes | `Y` yes, `N` no | This currency is member if the European Monetary Union; default `'N'::bpchar` |
| `emuentrydate` | EMU Entry Date | timestamp without time zone |  |  |  | Date when the currency joined / will join the EMU |
| `emurate` | EMU Rate | numeric |  |  |  | Official rate to the Euro; default `0` |
| `roundofffactor` | Round Off Factor | numeric |  |  |  | Used to Round Off Payment Amount |
| `c_currency_uu` | C_Currency_UU | character varying(36) |  |  |  | C_Currency_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `c_currency.c_currency_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_currency.c_currency_isemumember_check` | `isemumember = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_currency.c_currency_iseuro_check` | `iseuro = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | c_currency.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_currency.ad_org_id → ad_org.ad_org_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_REGISTRATION](../../../source/data-model/ad/ad_registration.md) | ad_registration.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | ad_role.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [A_ASSET_ADDITION](../../../source/data-model/a/a_asset_addition.md) | a_asset_addition.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [A_ASSET_REVAL_ENTRY](../../../source/data-model/a/a_asset_reval_entry.md) | a_asset_reval_entry.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [A_DEPRECIATION_ENTRY](../../../source/data-model/a/a_depreciation_entry.md) | a_depreciation_entry.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | c_acctschema.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_ALLOCATIONHDR](../../../source/data-model/c/c_allocationhdr.md) | c_allocationhdr.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) | c_bankaccount.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_BANKACCOUNT_PROCESSOR](../../../source/data-model/c/c_bankaccount_processor.md) | c_bankaccount_processor.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_BANKSTATEMENTLINE](../../../source/data-model/c/c_bankstatementline.md) | c_bankstatementline.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_BANKTRANSFER](../../../source/data-model/c/c_banktransfer.md) | c_banktransfer.from_c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_CASHBOOK](../../../source/data-model/c/c_cashbook.md) | c_cashbook.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_CASHLINE](../../../source/data-model/c/c_cashline.md) | c_cashline.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_COMMISSION](../../../source/data-model/c/c_commission.md) | c_commission.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_COMMISSIONDETAIL](../../../source/data-model/c/c_commissiondetail.md) | c_commissiondetail.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_CONVERSION_RATE](../../../source/data-model/c/c_conversion_rate.md) | c_conversion_rate.c_currency_id_to → c_currency.c_currency_id | NO ACTION |
| [C_COUNTRY](../../../source/data-model/c/c_country.md) | c_country.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_CURRENCY_ACCT](../../../source/data-model/c/c_currency_acct.md) | c_currency_acct.c_currency_id → c_currency.c_currency_id | CASCADE |
| [C_CURRENCY_TRL](../../../source/data-model/c/c_currency_trl.md) | c_currency_trl.c_currency_id → c_currency.c_currency_id | CASCADE |
| [C_CYCLE](../../../source/data-model/c/c_cycle.md) | c_cycle.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_DEPOSITBATCH](../../../source/data-model/c/c_depositbatch.md) | c_depositbatch.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_DUNNINGRUNENTRY](../../../source/data-model/c/c_dunningrunentry.md) | c_dunningrunentry.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | c_elementvalue.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_invoice.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_INVOICEBATCH](../../../source/data-model/c/c_invoicebatch.md) | c_invoicebatch.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_OPPORTUNITY](../../../source/data-model/c/c_opportunity.md) | c_opportunity.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_order.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | c_orderline.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_payment.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_PAYMENTPROCESSOR](../../../source/data-model/c/c_paymentprocessor.md) | c_paymentprocessor.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_PAYMENTTRANSACTION](../../../source/data-model/c/c_paymenttransaction.md) | c_paymenttransaction.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_project.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_REVENUERECOGNITION_PLAN](../../../source/data-model/c/c_revenuerecognition_plan.md) | c_revenuerecognition_plan.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_RFQ](../../../source/data-model/c/c_rfq.md) | c_rfq.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_RFQRESPONSE](../../../source/data-model/c/c_rfqresponse.md) | c_rfqresponse.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_TAXDECLARATIONLINE](../../../source/data-model/c/c_taxdeclarationline.md) | c_taxdeclarationline.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [FACT_ACCT](../../../source/data-model/fact/fact_acct.md) | fact_acct.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [GL_JOURNAL](../../../source/data-model/gl/gl_journal.md) | gl_journal.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [GL_JOURNALBATCH](../../../source/data-model/gl/gl_journalbatch.md) | gl_journalbatch.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [GL_JOURNALLINE](../../../source/data-model/gl/gl_journalline.md) | gl_journalline.c_currency_id → c_currency.c_currency_id | NO ACTION |
| `I_BANKSTATEMENT` | i_bankstatement.c_currency_id → c_currency.c_currency_id | SET NULL |
| `I_CONVERSION_RATE` | i_conversion_rate.c_currency_id → c_currency.c_currency_id | SET NULL |
| `I_FAJOURNAL` | i_fajournal.c_currency_id → c_currency.c_currency_id | NO ACTION |
| `I_FIXEDASSET` | i_fixedasset.c_currency_id → c_currency.c_currency_id | NO ACTION |
| `I_GLJOURNAL` | i_gljournal.c_currency_id → c_currency.c_currency_id | SET NULL |
| `I_INVOICE` | i_invoice.c_currency_id → c_currency.c_currency_id | SET NULL |
| `I_ORDER` | i_order.c_currency_id → c_currency.c_currency_id | SET NULL |
| `I_PAYMENT` | i_payment.c_currency_id → c_currency.c_currency_id | NO ACTION |
| `I_PRICELIST` | i_pricelist.c_currency_id → c_currency.c_currency_id | NO ACTION |
| `I_PRODUCT` | i_product.c_currency_id → c_currency.c_currency_id | SET NULL |
| [M_BP_PRICE](../../../source/data-model/m/m_bp_price.md) | m_bp_price.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [M_FREIGHT](../../../source/data-model/m/m_freight.md) | m_freight.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [M_INVENTORY](../../../source/data-model/m/m_inventory.md) | m_inventory.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [M_PACKAGE](../../../source/data-model/m/m_package.md) | m_package.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) | m_pricelist.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [M_PRODUCT_PO](../../../source/data-model/m/m_product_po.md) | m_product_po.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [M_RMA](../../../source/data-model/m/m_rma.md) | m_rma.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [M_SHIPPINGTRANSACTION](../../../source/data-model/m/m_shippingtransaction.md) | m_shippingtransaction.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [PA_REPORTCOLUMN](../../../source/data-model/pa/pa_reportcolumn.md) | pa_reportcolumn.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [S_TIMEEXPENSELINE](../../../source/data-model/s/s_timeexpenseline.md) | s_timeexpenseline.c_currency_id → c_currency.c_currency_id | NO ACTION |
| `T_AGING` | t_aging.c_currency_id → c_currency.c_currency_id | CASCADE |
| `T_INVENTORYVALUE` | t_inventoryvalue.c_currency_id → c_currency.c_currency_id | CASCADE |

```mermaid
erDiagram
  AD_CLIENT ||--o{ C_CURRENCY : ""
  AD_ORG ||--o{ C_CURRENCY : ""
  C_CURRENCY ||--o{ AD_REGISTRATION : ""
  C_CURRENCY ||--o{ AD_ROLE : ""
  C_CURRENCY ||--o{ A_ASSET_ADDITION : ""
  C_CURRENCY ||--o{ A_ASSET_REVAL_ENTRY : ""
  C_CURRENCY ||--o{ A_DEPRECIATION_ENTRY : ""
  C_CURRENCY ||--o{ C_ACCTSCHEMA : ""
  C_CURRENCY ||--o{ C_ALLOCATIONHDR : ""
  C_CURRENCY ||--o{ C_BANKACCOUNT : ""
  C_CURRENCY ||--o{ C_BANKACCOUNT_PROCESSOR : ""
  C_CURRENCY ||--o{ C_BANKSTATEMENTLINE : ""
  C_CURRENCY ||--o{ C_BANKTRANSFER : ""
  C_CURRENCY ||--o{ C_CASHBOOK : ""
  C_CURRENCY ||--o{ C_CASHLINE : ""
  C_CURRENCY ||--o{ C_COMMISSION : ""
  C_CURRENCY ||--o{ C_COMMISSIONDETAIL : ""
  C_CURRENCY ||--o{ C_CONVERSION_RATE : ""
  C_CURRENCY ||--o{ C_COUNTRY : ""
  C_CURRENCY ||--o{ C_CURRENCY_ACCT : ""
  C_CURRENCY ||--o{ C_CURRENCY_TRL : ""
  C_CURRENCY ||--o{ C_CYCLE : ""
  C_CURRENCY ||--o{ C_DEPOSITBATCH : ""
  C_CURRENCY ||--o{ C_DUNNINGRUNENTRY : ""
  C_CURRENCY ||--o{ C_ELEMENTVALUE : ""
  C_CURRENCY ||--o{ C_INVOICE : ""
  C_CURRENCY ||--o{ C_INVOICEBATCH : ""
  C_CURRENCY ||--o{ C_OPPORTUNITY : ""
  C_CURRENCY ||--o{ C_ORDER : ""
```

35 more neighbour(s) not drawn.

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

declared: read (all 21 rows).

| actor | name |
|---|---|
| component | `org.adempiere.base` |
| component | `org.adempiere.base.process` |
| component | `org.adempiere.ui` |
| component | `org.adempiere.ui.zk` |
| routine | [InvoiceopenToDate](../../../source/logic/invoiceopentodate.md) |
| routine | [InvoicepaidToDate](../../../source/logic/invoicepaidtodate.md) |
| routine | [M_PRICELIST_CREATE](../../../source/logic/m_pricelist_create.md) |
| routine | `c_invoice_header_v` |
| routine | `c_order_header_v` |
| routine | `c_rfqresponse_v` |
| routine | `c_rfqresponse_vt` |
| routine | [currencyRate](../../../source/logic/currencyrate.md) |
| routine | [currencyRound](../../../source/logic/currencyround.md) |
| routine | [invoiceOpen](../../../source/logic/invoiceopen.md) |
| routine | [invoicePaid](../../../source/logic/invoicepaid.md) |
| routine | [invoiceopen](../../../source/logic/invoiceopen.md) |
| routine | [paymentAllocated](../../../source/logic/paymentallocated.md) |
| routine | [paymentAvailable](../../../source/logic/paymentavailable.md) |
| routine | [paymentTermDiscount](../../../source/logic/paymenttermdiscount.md) |
| routine | [paymenttermDiscount](../../../source/logic/paymenttermdiscount.md) |
| routine | `rv_fact_adaxa` |

## Schema history

17 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CURSYMBOL | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_CURRENCY_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.RoundOffFactor.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_currency.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
