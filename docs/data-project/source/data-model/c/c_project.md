---
title: "C_PROJECT"
order: 138
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.110b57
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_PROJECT

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Project`, access level 3 - Client - Org.

## Columns

48 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_project_id` | Project | numeric(10,0) | PK | yes |  | Financial Project |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `value` | Search Key | character varying(40) |  | yes |  | Search key for the record in the format required - must be unique |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `note` | Note | character varying(2000) |  |  |  | Optional additional user defined information |
| `issummary` | Summary Level | character(1) |  | yes | `Y` yes, `N` no | This is a summary entity; default `'N'::bpchar` |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner |
| `c_bpartner_location_id` | Partner Location | numeric(10,0) | → [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) |  |  | Identifies the (ship to) address for this Business Partner |
| `poreference` | Order Reference | character varying(20) |  |  |  | Transaction Reference Number (Sales Order, Purchase Order) of your Business Partner |
| `c_paymentterm_id` | Payment Term | numeric(10,0) | → [C_PAYMENTTERM](../../../source/data-model/c/c_paymentterm.md) |  |  | The terms of Payment (timing, discount) |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) | yes |  | The Currency for this record |
| `m_pricelist_version_id` | Price List Version | numeric(10,0) | → [M_PRICELIST_VERSION](../../../source/data-model/m/m_pricelist_version.md) |  |  | Identifies a unique instance of a Price List |
| `c_campaign_id` | Campaign | numeric(10,0) | → [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  | Marketing Campaign |
| `iscommitment` | Commitment | character(1) |  | yes | `Y` yes, `N` no | Is this document a (legal) commitment?; default `'Y'::bpchar` |
| `plannedamt` | Planned Amount | numeric |  | yes |  | Planned amount for this project; default `0` |
| `plannedqty` | Planned Quantity | numeric |  | yes |  | Planned quantity for this project; default `0` |
| `plannedmarginamt` | Planned Margin | numeric |  | yes |  | Project&#039;s planned margin amount; default `0` |
| `committedamt` | Committed Amount | numeric |  | yes |  | The (legal) commitment amount; default `0` |
| `datecontract` | Contract Date | timestamp without time zone |  |  |  | The (planned) effective date of this document. |
| `datefinish` | Finish Date | timestamp without time zone |  |  |  | Finish or (planned) completion date |
| `generateto` | Generate To | character(1) |  |  |  | Generate To |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `salesrep_id` | Sales Representative | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) (code) |  |  | Sales Representative or Company Agent |
| `copyfrom` | Copy From | character(1) |  |  |  | Copy From Record |
| `c_projecttype_id` | Project Type | numeric(10,0) | → [C_PROJECTTYPE](../../../source/data-model/c/c_projecttype.md) |  |  | Type of the project |
| `committedqty` | Committed Quantity | numeric |  | yes |  | The (legal) commitment Quantity; default `0` |
| `invoicedamt` | Invoiced Amount | numeric |  | yes |  | The amount invoiced; default `0` |
| `invoicedqty` | Quantity Invoiced | numeric |  | yes |  | The quantity invoiced; default `0` |
| `projectbalanceamt` | Project Balance | numeric |  | yes |  | Total Project Balance; default `0` |
| `c_phase_id` | Standard Phase | numeric(10,0) | → [C_PHASE](../../../source/data-model/c/c_phase.md) |  |  | Standard Phase of the Project Type |
| `iscommitceiling` | Commitment is Ceiling | character(1) |  | yes | `Y` yes, `N` no | The commitment amount/quantity is the chargeable ceiling; default `'N'::bpchar` |
| `m_warehouse_id` | Warehouse | numeric(10,0) | → [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) |  |  | Storage Warehouse and Service Point |
| `projectcategory` | Project Category | character(1) |  |  | `A` Asset Project, `N` General, `S` Service (Charge) Project, [1 more](#codes) | Project Category; default `'N'::bpchar` |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `c_bpartnersr_id` | BPartner (Agent) | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) (code) |  |  | Business Partner (Agent or Sales Rep) |
| `projinvoicerule` | Invoice Rule | character(1) |  | yes | `-` None, `C` Committed Amount, `P` Product  Quantity, [2 more](#codes) | Invoice Rule for the project; default `'-'::bpchar` |
| `projectlinelevel` | Line Level | character(1) |  | yes | `A` Phase, `P` Project, `T` Task | Project Line Level; default `'P'::bpchar` |
| `c_project_uu` | C_Project_UU | character varying(36) |  |  |  | C_Project_UU; default `NULL::character varying` |
| `ad_orgtrx_id` | Trx Organization | numeric(10,0) |  |  |  | Performing or initiating organization; default `NULL::numeric` |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  | Business Activity; default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `c_project.c_project_generateto_check` | `generateto = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_project.c_project_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_project.c_project_iscommitment_check` | `iscommitment = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_project.c_project_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | c_project.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_project.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | c_project.ad_user_id → ad_user.ad_user_id | SET NULL |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | c_project.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_project.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | c_project.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | c_project.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_project.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_PAYMENTTERM](../../../source/data-model/c/c_paymentterm.md) | c_project.c_paymentterm_id → c_paymentterm.c_paymentterm_id | NO ACTION |
| [C_PHASE](../../../source/data-model/c/c_phase.md) | c_project.c_phase_id → c_phase.c_phase_id | NO ACTION |
| [C_PROJECTTYPE](../../../source/data-model/c/c_projecttype.md) | c_project.c_projecttype_id → c_projecttype.c_projecttype_id | NO ACTION |
| [M_PRICELIST_VERSION](../../../source/data-model/m/m_pricelist_version.md) | c_project.m_pricelist_version_id → m_pricelist_version.m_pricelist_version_id | NO ACTION |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | c_project.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_asset.c_project_id → c_project.c_project_id | NO ACTION |
| [A_ASSET_ADDITION](../../../source/data-model/a/a_asset_addition.md) | a_asset_addition.c_project_id → c_project.c_project_id | NO ACTION |
| [C_ACCTSCHEMA_ELEMENT](../../../source/data-model/c/c_acctschema_element.md) | c_acctschema_element.c_project_id → c_project.c_project_id | NO ACTION |
| [C_CASH](../../../source/data-model/c/c_cash.md) | c_cash.c_project_id → c_project.c_project_id | NO ACTION |
| [C_CASHPLAN](../../../source/data-model/c/c_cashplan.md) | c_cashplan.c_project_id → c_project.c_project_id | NO ACTION |
| [C_CASHPLANLINE](../../../source/data-model/c/c_cashplanline.md) | c_cashplanline.c_project_id → c_project.c_project_id | NO ACTION |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_invoice.c_project_id → c_project.c_project_id | NO ACTION |
| [C_INVOICEBATCHLINE](../../../source/data-model/c/c_invoicebatchline.md) | c_invoicebatchline.c_project_id → c_project.c_project_id | NO ACTION |
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | c_invoiceline.c_project_id → c_project.c_project_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_order.c_project_id → c_project.c_project_id | NO ACTION |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | c_orderline.c_project_id → c_project.c_project_id | NO ACTION |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_payment.c_project_id → c_project.c_project_id | NO ACTION |
| [C_PAYMENTTRANSACTION](../../../source/data-model/c/c_paymenttransaction.md) | c_paymenttransaction.c_project_id → c_project.c_project_id | NO ACTION |
| [C_PROJECTISSUE](../../../source/data-model/c/c_projectissue.md) | c_projectissue.c_project_id → c_project.c_project_id | NO ACTION |
| [C_PROJECTLINE](../../../source/data-model/c/c_projectline.md) | c_projectline.c_project_id → c_project.c_project_id | CASCADE |
| [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) | c_projectphase.c_project_id → c_project.c_project_id | NO ACTION |
| [C_PROJECT_ACCT](../../../source/data-model/c/c_project_acct.md) | c_project_acct.c_project_id → c_project.c_project_id | CASCADE |
| [C_RECURRING](../../../source/data-model/c/c_recurring.md) | c_recurring.c_project_id → c_project.c_project_id | NO ACTION |
| [C_RECURRING_RUN](../../../source/data-model/c/c_recurring_run.md) | c_recurring_run.c_project_id → c_project.c_project_id | NO ACTION |
| [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | c_validcombination.c_project_id → c_project.c_project_id | NO ACTION |
| [DD_ORDER](../../../source/data-model/dd/dd_order.md) | dd_order.c_project_id → c_project.c_project_id | NO ACTION |
| [DD_ORDERLINE](../../../source/data-model/dd/dd_orderline.md) | dd_orderline.c_project_id → c_project.c_project_id | NO ACTION |
| [FACT_ACCT](../../../source/data-model/fact/fact_acct.md) | fact_acct.c_project_id → c_project.c_project_id | NO ACTION |
| [FACT_ACCT_SUMMARY](../../../source/data-model/fact/fact_acct_summary.md) | fact_acct_summary.c_project_id → c_project.c_project_id | NO ACTION |
| [GL_DISTRIBUTION](../../../source/data-model/gl/gl_distribution.md) | gl_distribution.c_project_id → c_project.c_project_id | NO ACTION |
| [GL_DISTRIBUTIONLINE](../../../source/data-model/gl/gl_distributionline.md) | gl_distributionline.c_project_id → c_project.c_project_id | NO ACTION |
| [GL_JOURNALLINE](../../../source/data-model/gl/gl_journalline.md) | gl_journalline.c_project_id → c_project.c_project_id | NO ACTION |
| [HR_CONTRACT](../../../source/data-model/hr/hr_contract.md) | hr_contract.c_project_id → c_project.c_project_id | NO ACTION |
| [HR_MOVEMENT](../../../source/data-model/hr/hr_movement.md) | hr_movement.c_project_id → c_project.c_project_id | NO ACTION |
| `I_FAJOURNAL` | i_fajournal.c_project_id → c_project.c_project_id | NO ACTION |
| `I_GLJOURNAL` | i_gljournal.c_project_id → c_project.c_project_id | SET NULL |
| `I_INVOICE` | i_invoice.c_project_id → c_project.c_project_id | SET NULL |
| `I_MOVEMENT` | i_movement.c_project_id → c_project.c_project_id | NO ACTION |
| `I_ORDER` | i_order.c_project_id → c_project.c_project_id | SET NULL |
| [M_INOUT](../../../source/data-model/m/m_inout.md) | m_inout.c_project_id → c_project.c_project_id | NO ACTION |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | m_inoutline.c_project_id → c_project.c_project_id | NO ACTION |
| [M_INVENTORY](../../../source/data-model/m/m_inventory.md) | m_inventory.c_project_id → c_project.c_project_id | NO ACTION |
| [M_MOVEMENT](../../../source/data-model/m/m_movement.md) | m_movement.c_project_id → c_project.c_project_id | NO ACTION |
| [M_PRODUCTION](../../../source/data-model/m/m_production.md) | m_production.c_project_id → c_project.c_project_id | NO ACTION |
| [PA_DOCUMENTSTATUS](../../../source/data-model/pa/pa_documentstatus.md) | pa_documentstatus.c_project_id → c_project.c_project_id | NO ACTION |
| [PA_REPORTCOLUMN](../../../source/data-model/pa/pa_reportcolumn.md) | pa_reportcolumn.c_project_id → c_project.c_project_id | NO ACTION |
| [PA_REPORTSOURCE](../../../source/data-model/pa/pa_reportsource.md) | pa_reportsource.c_project_id → c_project.c_project_id | NO ACTION |
| [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) | pp_cost_collector.c_project_id → c_project.c_project_id | NO ACTION |
| [PP_ORDER](../../../source/data-model/pp/pp_order.md) | pp_order.c_project_id → c_project.c_project_id | NO ACTION |
| [R_ISSUEPROJECT](../../../source/data-model/r/r_issueproject.md) | r_issueproject.c_project_id → c_project.c_project_id | NO ACTION |
| [R_REQUEST](../../../source/data-model/r/r_request.md) | r_request.c_project_id → c_project.c_project_id | NO ACTION |
| [R_REQUESTACTION](../../../source/data-model/r/r_requestaction.md) | r_requestaction.c_project_id → c_project.c_project_id | NO ACTION |
| [S_TIMEEXPENSELINE](../../../source/data-model/s/s_timeexpenseline.md) | s_timeexpenseline.c_project_id → c_project.c_project_id | NO ACTION |
| `T_AGING` | t_aging.c_project_id → c_project.c_project_id | CASCADE |

```mermaid
erDiagram
  AD_CLIENT ||--o{ C_PROJECT : ""
  AD_ORG ||--o{ C_PROJECT : ""
  AD_USER ||--o{ C_PROJECT : ""
  C_ACTIVITY ||--o{ C_PROJECT : ""
  C_BPARTNER ||--o{ C_PROJECT : ""
  C_BPARTNER_LOCATION ||--o{ C_PROJECT : ""
  C_CAMPAIGN ||--o{ C_PROJECT : ""
  C_CURRENCY ||--o{ C_PROJECT : ""
  C_PAYMENTTERM ||--o{ C_PROJECT : ""
  C_PHASE ||--o{ C_PROJECT : ""
  C_PROJECT ||--o{ A_ASSET : ""
  C_PROJECT ||--o{ A_ASSET_ADDITION : ""
  C_PROJECT ||--o{ C_ACCTSCHEMA_ELEMENT : ""
  C_PROJECT ||--o{ C_CASH : ""
  C_PROJECT ||--o{ C_CASHPLAN : ""
  C_PROJECT ||--o{ C_CASHPLANLINE : ""
  C_PROJECT ||--o{ C_INVOICE : ""
  C_PROJECT ||--o{ C_INVOICEBATCHLINE : ""
  C_PROJECT ||--o{ C_INVOICELINE : ""
  C_PROJECT ||--o{ C_ORDER : ""
  C_PROJECT ||--o{ C_ORDERLINE : ""
  C_PROJECT ||--o{ C_PAYMENT : ""
  C_PROJECT ||--o{ C_PAYMENTTRANSACTION : ""
  C_PROJECT ||--o{ C_PROJECTISSUE : ""
  C_PROJECT ||--o{ C_PROJECTLINE : ""
  C_PROJECT ||--o{ C_PROJECTPHASE : ""
  C_PROJECT ||--o{ C_PROJECT_ACCT : ""
  C_PROJECT ||--o{ C_RECURRING : ""
  C_PROJECTTYPE ||--o{ C_PROJECT : ""
```

33 more neighbour(s) not drawn.

## Codes

The values the application's code names for 3 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `PROJECTCATEGORY` | `A` | Asset Project |
| `PROJECTCATEGORY` | `N` | General |
| `PROJECTCATEGORY` | `S` | Service (Charge) Project |
| `PROJECTCATEGORY` | `W` | Work Order (Job) |
| `PROJECTLINELEVEL` | `A` | Phase |
| `PROJECTLINELEVEL` | `P` | Project |
| `PROJECTLINELEVEL` | `T` | Task |
| `PROJINVOICERULE` | `-` | None |
| `PROJINVOICERULE` | `C` | Committed Amount |
| `PROJINVOICERULE` | `P` | Product  Quantity |
| `PROJINVOICERULE` | `T` | Time&amp;Material |
| `PROJINVOICERULE` | `c` | Time&amp;Material max Committed |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | insert, update |
| component | `org.adempiere.base.process` | read |
| component | `org.adempiere.ui` | read |
| routine | `c_project_details_v` | read |
| routine | `c_project_details_vt` | read |
| routine | `c_project_header_v` | read |
| routine | `c_project_header_vt` | read |
| routine | `rv_fact_adaxa` | read |
| routine | `rv_projectcycle` | read |
| routine | `rv_unposted` | read |

## Schema history

61 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_project.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
