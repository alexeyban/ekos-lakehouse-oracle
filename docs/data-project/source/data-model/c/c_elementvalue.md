---
title: "C_ELEMENTVALUE"
order: 89
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.1288cf
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_ELEMENTVALUE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_ElementValue`, access level 2 - Client.

## Columns

30 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_elementvalue_id` | Account Element | numeric(10,0) | PK | yes |  | Account Element |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `value` | Search Key | character varying(40) |  | yes |  | Search key for the record in the format required - must be unique |
| `name` | Name | character varying(120) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `accounttype` | Account Type | character(1) |  | yes | `A` Asset, `E` Expense, `L` Liability, [3 more](#codes) | Indicates the type of account |
| `accountsign` | Account Sign | character(1) |  | yes | `C` Credit, `D` Debit, `N` Natural | Indicates the Natural Sign of the Account as a Debit or Credit |
| `isdoccontrolled` | Document Controlled | character(1) |  |  | `Y` yes, `N` no | Control account - If an account is controlled by a document, you cannot post manually to it; default `'N'::bpchar` |
| `c_element_id` | Element | numeric(10,0) | → [C_ELEMENT](../../../source/data-model/c/c_element.md) | yes |  | Accounting Element |
| `issummary` | Summary Level | character(1) |  | yes | `Y` yes, `N` no | This is a summary entity; default `'N'::bpchar` |
| `validfrom` | Valid from | timestamp without time zone |  |  |  | Valid from including this date (first day) |
| `validto` | Valid to | timestamp without time zone |  |  |  | Valid to including this date (last day) |
| `postactual` | Post Actual | character(1) |  | yes | `Y` yes, `N` no | Actual Values can be posted; default `'Y'::bpchar` |
| `postbudget` | Post Budget | character(1) |  | yes | `Y` yes, `N` no | Budget values can be posted; default `'Y'::bpchar` |
| `postencumbrance` | Post Encumbrance | character(1) |  | yes | `Y` yes, `N` no | Post commitments to this account; default `'Y'::bpchar` |
| `poststatistical` | Post Statistical | character(1) |  | yes | `Y` yes, `N` no | Post statistical quantities to this account?; default `'Y'::bpchar` |
| `isbankaccount` | Bank Account | character(1) |  |  | `Y` yes, `N` no | Indicates if this is the Bank Account; default `'N'::bpchar` |
| `c_bankaccount_id` | Bank Account | numeric(10,0) | → [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) |  |  | Account at the Bank |
| `isforeigncurrency` | Foreign Currency Account | character(1) |  |  | `Y` yes, `N` no | Balances in foreign currency accounts are held in the nominated currency; default `'N'::bpchar` |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  | The Currency for this record |
| `c_elementvalue_uu` | C_ElementValue_UU | character varying(36) |  |  |  | C_ElementValue_UU; default `NULL::character varying` |
| `isdetailbpartner` | Manage Business Partners | character(1) |  | yes | `Y` yes, `N` no | Manage Business Partners; default `'N'::bpchar` |
| `isdetailproduct` | Manage Products | character(1) |  | yes | `Y` yes, `N` no | Manage Products; default `'N'::bpchar` |
| `bpartnertype` | Business Partner Type | character(1) |  |  | `C` Customer, `E` Employee, `V` Vendor | Business Partner Type; default `NULL::bpchar` |

## Check constraints

| name | expression |
|---|---|
| `c_elementvalue.c_elementvalue_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_elementvalue.c_elementvalue_isbankaccount_check` | `isbankaccount = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_elementvalue.c_elementvalue_isdetailbpartner_check` | `isdetailbpartner = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_elementvalue.c_elementvalue_isdetailproduct_check` | `isdetailproduct = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_elementvalue.c_elementvalue_isdoccontrolled_check` | `isdoccontrolled = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_elementvalue.c_elementvalue_isforeigncurrency_check` | `isforeigncurrency = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_elementvalue.c_elementvalue_postactual_check` | `postactual = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_elementvalue.c_elementvalue_postbudget_check` | `postbudget = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_elementvalue.c_elementvalue_postencumbrance_check` | `postencumbrance = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_elementvalue.c_elementvalue_poststatistical_check` | `poststatistical = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | c_elementvalue.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_elementvalue.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) | c_elementvalue.c_bankaccount_id → c_bankaccount.c_bankaccount_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_elementvalue.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_ELEMENT](../../../source/data-model/c/c_element.md) | c_elementvalue.c_element_id → c_element.c_element_id | CASCADE |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_ACCTSCHEMA_ELEMENT](../../../source/data-model/c/c_acctschema_element.md) | c_acctschema_element.c_elementvalue_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_CASH](../../../source/data-model/c/c_cash.md) | c_cash.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_CASHPLAN](../../../source/data-model/c/c_cashplan.md) | c_cashplan.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_CASHPLANLINE](../../../source/data-model/c/c_cashplanline.md) | c_cashplanline.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_ELEMENTVALUE_TRL](../../../source/data-model/c/c_elementvalue_trl.md) | c_elementvalue_trl.c_elementvalue_id → c_elementvalue.c_elementvalue_id | CASCADE |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_invoice.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_INVOICEBATCHLINE](../../../source/data-model/c/c_invoicebatchline.md) | c_invoicebatchline.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | c_invoiceline.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_order.user2_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | c_orderline.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_payment.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_PAYMENTTRANSACTION](../../../source/data-model/c/c_paymenttransaction.md) | c_paymenttransaction.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_SUBACCT](../../../source/data-model/c/c_subacct.md) | c_subacct.c_elementvalue_id → c_elementvalue.c_elementvalue_id | CASCADE |
| [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | c_validcombination.account_id → c_elementvalue.c_elementvalue_id | CASCADE |
| [DD_ORDER](../../../source/data-model/dd/dd_order.md) | dd_order.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [DD_ORDERLINE](../../../source/data-model/dd/dd_orderline.md) | dd_orderline.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [FACT_ACCT](../../../source/data-model/fact/fact_acct.md) | fact_acct.account_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [FACT_ACCT_SUMMARY](../../../source/data-model/fact/fact_acct_summary.md) | fact_acct_summary.account_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [GL_DISTRIBUTION](../../../source/data-model/gl/gl_distribution.md) | gl_distribution.account_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [GL_DISTRIBUTIONLINE](../../../source/data-model/gl/gl_distributionline.md) | gl_distributionline.account_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [GL_FUNDRESTRICTION](../../../source/data-model/gl/gl_fundrestriction.md) | gl_fundrestriction.c_elementvalue_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [GL_JOURNALGENERATOR](../../../source/data-model/gl/gl_journalgenerator.md) | gl_journalgenerator.c_elementvalueadjustcr_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [GL_JOURNALGENERATORLINE](../../../source/data-model/gl/gl_journalgeneratorline.md) | gl_journalgeneratorline.c_elementvaluecr_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [GL_JOURNALGENERATORSOURCE](../../../source/data-model/gl/gl_journalgeneratorsource.md) | gl_journalgeneratorsource.c_elementvalue_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [GL_JOURNALLINE](../../../source/data-model/gl/gl_journalline.md) | gl_journalline.account_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [HR_CONCEPT_ACCT](../../../source/data-model/hr/hr_concept_acct.md) | hr_concept_acct.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [HR_MOVEMENT](../../../source/data-model/hr/hr_movement.md) | hr_movement.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| `I_ELEMENTVALUE` | i_elementvalue.c_elementvalue_id → c_elementvalue.c_elementvalue_id | SET NULL |
| `I_FAJOURNAL` | i_fajournal.account_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| `I_GLJOURNAL` | i_gljournal.account_id → c_elementvalue.c_elementvalue_id | SET NULL |
| `I_REPORTLINE` | i_reportline.c_elementvalue_id → c_elementvalue.c_elementvalue_id | SET NULL |
| [M_INOUT](../../../source/data-model/m/m_inout.md) | m_inout.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | m_inoutline.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [M_INVENTORY](../../../source/data-model/m/m_inventory.md) | m_inventory.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [M_MOVEMENT](../../../source/data-model/m/m_movement.md) | m_movement.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [M_PRODUCTION](../../../source/data-model/m/m_production.md) | m_production.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [PA_RATIOELEMENT](../../../source/data-model/pa/pa_ratioelement.md) | pa_ratioelement.account_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [PA_REPORTCOLUMN](../../../source/data-model/pa/pa_reportcolumn.md) | pa_reportcolumn.c_elementvalue_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [PA_REPORTSOURCE](../../../source/data-model/pa/pa_reportsource.md) | pa_reportsource.c_elementvalue_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [PP_ORDER](../../../source/data-model/pp/pp_order.md) | pp_order.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ C_ELEMENTVALUE : ""
  AD_ORG ||--o{ C_ELEMENTVALUE : ""
  C_BANKACCOUNT ||--o{ C_ELEMENTVALUE : ""
  C_CURRENCY ||--o{ C_ELEMENTVALUE : ""
  C_ELEMENT ||--o{ C_ELEMENTVALUE : ""
  C_ELEMENTVALUE ||--o{ C_ACCTSCHEMA_ELEMENT : ""
  C_ELEMENTVALUE ||--o{ C_CASH : ""
  C_ELEMENTVALUE ||--o{ C_CASHPLAN : ""
  C_ELEMENTVALUE ||--o{ C_CASHPLANLINE : ""
  C_ELEMENTVALUE ||--o{ C_ELEMENTVALUE_TRL : ""
  C_ELEMENTVALUE ||--o{ C_INVOICE : ""
  C_ELEMENTVALUE ||--o{ C_INVOICEBATCHLINE : ""
  C_ELEMENTVALUE ||--o{ C_INVOICELINE : ""
  C_ELEMENTVALUE ||--o{ C_ORDER : ""
  C_ELEMENTVALUE ||--o{ C_ORDERLINE : ""
  C_ELEMENTVALUE ||--o{ C_PAYMENT : ""
  C_ELEMENTVALUE ||--o{ C_PAYMENTTRANSACTION : ""
  C_ELEMENTVALUE ||--o{ C_SUBACCT : ""
  C_ELEMENTVALUE ||--o{ C_VALIDCOMBINATION : ""
  C_ELEMENTVALUE ||--o{ DD_ORDER : ""
  C_ELEMENTVALUE ||--o{ DD_ORDERLINE : ""
  C_ELEMENTVALUE ||--o{ FACT_ACCT : ""
  C_ELEMENTVALUE ||--o{ FACT_ACCT_SUMMARY : ""
  C_ELEMENTVALUE ||--o{ GL_DISTRIBUTION : ""
  C_ELEMENTVALUE ||--o{ GL_DISTRIBUTIONLINE : ""
  C_ELEMENTVALUE ||--o{ GL_FUNDRESTRICTION : ""
  C_ELEMENTVALUE ||--o{ GL_JOURNALGENERATOR : ""
  C_ELEMENTVALUE ||--o{ GL_JOURNALGENERATORLINE : ""
  C_ELEMENTVALUE ||--o{ GL_JOURNALGENERATORSOURCE : ""
```

16 more neighbour(s) not drawn.

## Codes

The values the application's code names for 3 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `ACCOUNTSIGN` | `C` | Credit |
| `ACCOUNTSIGN` | `D` | Debit |
| `ACCOUNTSIGN` | `N` | Natural |
| `ACCOUNTTYPE` | `A` | Asset |
| `ACCOUNTTYPE` | `E` | Expense |
| `ACCOUNTTYPE` | `L` | Liability |
| `ACCOUNTTYPE` | `M` | Memo |
| `ACCOUNTTYPE` | `O` | Owner&#039;s Equity |
| `ACCOUNTTYPE` | `R` | Revenue |
| `BPARTNERTYPE` | `C` | Customer |
| `BPARTNERTYPE` | `E` | Employee |
| `BPARTNERTYPE` | `V` | Vendor |

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

declared: read (all 6 rows).

| actor | name |
|---|---|
| component | `org.adempiere.base` |
| component | `org.adempiere.base.process` |
| component | `org.adempiere.ui` |
| routine | [acctBalance](../../../source/logic/acctbalance.md) |
| routine | `rv_fact_acct` |
| routine | `rv_fact_adaxa` |

## Schema history

37 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_elementvalue.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
