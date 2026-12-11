---
title: "C_PROJECT"
order: 138
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a2ea65
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_PROJECT

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Project`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_project_id` | numeric(10,0) | PK | yes | Project |  |  |  |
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
| `note` | character varying(2000) |  |  | Note |  |  |  |
| `issummary` | character(1) |  | yes | Summary Level |  |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `c_bpartner_location_id` | numeric(10,0) |  |  | Partner Location | [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) |  |  |
| `poreference` | character varying(20) |  |  | Order Reference |  |  |  |
| `c_paymentterm_id` | numeric(10,0) |  |  | Payment Term | [C_PAYMENTTERM](../../../source/data-model/c/c_paymentterm.md) |  |  |
| `c_currency_id` | numeric(10,0) |  | yes | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `m_pricelist_version_id` | numeric(10,0) |  |  | Price List Version | [M_PRICELIST_VERSION](../../../source/data-model/m/m_pricelist_version.md) |  |  |
| `c_campaign_id` | numeric(10,0) |  |  | Campaign | [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  |
| `iscommitment` | character(1) |  | yes | Commitment |  |  |  |
| `plannedamt` | numeric |  | yes | Planned Amount |  |  |  |
| `plannedqty` | numeric |  | yes | Planned Quantity |  |  |  |
| `plannedmarginamt` | numeric |  | yes | Planned Margin |  |  |  |
| `committedamt` | numeric |  | yes | Committed Amount |  |  |  |
| `datecontract` | timestamp without time zone |  |  | Contract Date |  |  |  |
| `datefinish` | timestamp without time zone |  |  | Finish Date |  |  |  |
| `generateto` | character(1) |  |  | Generate To |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `salesrep_id` | numeric(10,0) |  |  | Sales Representative | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `copyfrom` | character(1) |  |  | Copy From |  |  |  |
| `c_projecttype_id` | numeric(10,0) |  |  | Project Type |  |  |  |
| `committedqty` | numeric |  | yes | Committed Quantity |  |  |  |
| `invoicedamt` | numeric |  | yes | Invoiced Amount |  |  |  |
| `invoicedqty` | numeric |  | yes | Quantity Invoiced |  |  |  |
| `projectbalanceamt` | numeric |  | yes | Project Balance |  |  |  |
| `c_phase_id` | numeric(10,0) |  |  | Standard Phase | [C_PHASE](../../../source/data-model/c/c_phase.md) |  |  |
| `iscommitceiling` | character(1) |  | yes | Commitment is Ceiling |  |  |  |
| `m_warehouse_id` | numeric(10,0) |  |  | Warehouse | [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) |  |  |
| `projectcategory` | character(1) |  |  | Project Category |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `c_bpartnersr_id` | numeric(10,0) |  |  | BPartner (Agent) | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `projinvoicerule` | character(1) |  | yes | Invoice Rule |  |  |  |
| `projectlinelevel` | character(1) |  | yes | Line Level |  |  |  |
| `c_project_uu` | character varying(36) |  |  | C_Project_UU |  |  |  |
| `ad_orgtrx_id` | numeric(10,0) |  |  | Trx Organization |  |  |  |
| `c_activity_id` | numeric(10,0) |  |  | Activity | [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | insert, update |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| component | `org.adempiere.ui` | read |  |  |
| routine | `c_project_details_v` | read |  |  |
| routine | `c_project_details_vt` | read |  |  |
| routine | `c_project_header_v` | read |  |  |
| routine | `c_project_header_vt` | read |  |  |
| routine | `rv_fact_adaxa` | read |  |  |
| routine | `rv_projectcycle` | read |  |  |
| routine | `rv_unposted` | read |  |  |

## Schema history

61 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.c_project.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
