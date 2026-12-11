---
title: "C_CAMPAIGN"
order: 39
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.334b1e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_CAMPAIGN

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Campaign`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_campaign_id` | numeric(10,0) | PK | yes | Campaign |  |  |  |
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
| `c_channel_id` | numeric(10,0) |  |  | Channel | [C_CHANNEL](../../../source/data-model/c/c_channel.md) |  |  |
| `startdate` | timestamp without time zone |  |  | Start Date |  |  |  |
| `enddate` | timestamp without time zone |  |  | End Date |  |  |  |
| `costs` | numeric |  | yes | Costs |  |  |  |
| `issummary` | character(1) |  | yes | Summary Level |  |  |  |
| `c_campaign_uu` | character varying(36) |  |  | C_Campaign_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_campaign.c_campaign_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_CHANNEL](../../../source/data-model/c/c_channel.md) | c_campaign.c_channel_id → c_channel.c_channel_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_user.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_ACCTSCHEMA_ELEMENT](../../../source/data-model/c/c_acctschema_element.md) | c_acctschema_element.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_CAMPAIGN_TRL](../../../source/data-model/c/c_campaign_trl.md) | c_campaign_trl.c_campaign_id → c_campaign.c_campaign_id | CASCADE |
| [C_CASH](../../../source/data-model/c/c_cash.md) | c_cash.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_CASHPLAN](../../../source/data-model/c/c_cashplan.md) | c_cashplan.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_CASHPLANLINE](../../../source/data-model/c/c_cashplanline.md) | c_cashplanline.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_invoice.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | c_invoiceline.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_OPPORTUNITY](../../../source/data-model/c/c_opportunity.md) | c_opportunity.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_order.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | c_orderline.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_payment.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_PAYMENTTRANSACTION](../../../source/data-model/c/c_paymenttransaction.md) | c_paymenttransaction.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_project.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | c_validcombination.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [DD_ORDER](../../../source/data-model/dd/dd_order.md) | dd_order.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [DD_ORDERLINE](../../../source/data-model/dd/dd_orderline.md) | dd_orderline.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [FACT_ACCT](../../../source/data-model/fact/fact_acct.md) | fact_acct.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [FACT_ACCT_SUMMARY](../../../source/data-model/fact/fact_acct_summary.md) | fact_acct_summary.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [GL_DISTRIBUTION](../../../source/data-model/gl/gl_distribution.md) | gl_distribution.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [GL_DISTRIBUTIONLINE](../../../source/data-model/gl/gl_distributionline.md) | gl_distributionline.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [GL_JOURNALLINE](../../../source/data-model/gl/gl_journalline.md) | gl_journalline.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [HR_CONTRACT](../../../source/data-model/hr/hr_contract.md) | hr_contract.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [HR_MOVEMENT](../../../source/data-model/hr/hr_movement.md) | hr_movement.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| `I_FAJOURNAL` | i_fajournal.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| `I_GLJOURNAL` | i_gljournal.c_campaign_id → c_campaign.c_campaign_id | SET NULL |
| `I_INVOICE` | i_invoice.c_campaign_id → c_campaign.c_campaign_id | SET NULL |
| `I_MOVEMENT` | i_movement.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| `I_ORDER` | i_order.c_campaign_id → c_campaign.c_campaign_id | SET NULL |
| [M_INOUT](../../../source/data-model/m/m_inout.md) | m_inout.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | m_inoutline.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [M_INVENTORY](../../../source/data-model/m/m_inventory.md) | m_inventory.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [M_MOVEMENT](../../../source/data-model/m/m_movement.md) | m_movement.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [M_PRODUCTION](../../../source/data-model/m/m_production.md) | m_production.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [M_PROMOTION](../../../source/data-model/m/m_promotion.md) | m_promotion.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [PA_REPORTCOLUMN](../../../source/data-model/pa/pa_reportcolumn.md) | pa_reportcolumn.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [PA_REPORTSOURCE](../../../source/data-model/pa/pa_reportsource.md) | pa_reportsource.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) | pp_cost_collector.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [PP_ORDER](../../../source/data-model/pp/pp_order.md) | pp_order.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [R_REQUEST](../../../source/data-model/r/r_request.md) | r_request.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [S_TIMEEXPENSELINE](../../../source/data-model/s/s_timeexpenseline.md) | s_timeexpenseline.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| `T_AGING` | t_aging.c_campaign_id → c_campaign.c_campaign_id | CASCADE |

```mermaid
erDiagram
  C_CAMPAIGN ||--o{ AD_USER : ""
  C_CAMPAIGN ||--o{ C_ACCTSCHEMA_ELEMENT : ""
  C_CAMPAIGN ||--o{ C_CAMPAIGN_TRL : ""
  C_CAMPAIGN ||--o{ C_CASH : ""
  C_CAMPAIGN ||--o{ C_CASHPLAN : ""
  C_CAMPAIGN ||--o{ C_CASHPLANLINE : ""
  C_CAMPAIGN ||--o{ C_INVOICE : ""
  C_CAMPAIGN ||--o{ C_INVOICELINE : ""
  C_CAMPAIGN ||--o{ C_OPPORTUNITY : ""
  C_CAMPAIGN ||--o{ C_ORDER : ""
  C_CAMPAIGN ||--o{ C_ORDERLINE : ""
  C_CAMPAIGN ||--o{ C_PAYMENT : ""
  C_CAMPAIGN ||--o{ C_PAYMENTTRANSACTION : ""
  C_CAMPAIGN ||--o{ C_PROJECT : ""
  C_CAMPAIGN ||--o{ C_VALIDCOMBINATION : ""
  C_CAMPAIGN ||--o{ DD_ORDER : ""
  C_CAMPAIGN ||--o{ DD_ORDERLINE : ""
  C_CAMPAIGN ||--o{ FACT_ACCT : ""
  C_CAMPAIGN ||--o{ FACT_ACCT_SUMMARY : ""
  C_CAMPAIGN ||--o{ GL_DISTRIBUTION : ""
  C_CAMPAIGN ||--o{ GL_DISTRIBUTIONLINE : ""
  C_CAMPAIGN ||--o{ GL_JOURNALLINE : ""
  C_CAMPAIGN ||--o{ HR_CONTRACT : ""
  C_CAMPAIGN ||--o{ HR_MOVEMENT : ""
  C_CAMPAIGN ||--o{ I_FAJOURNAL : ""
  C_CAMPAIGN ||--o{ I_GLJOURNAL : ""
  C_CAMPAIGN ||--o{ I_INVOICE : ""
  C_CAMPAIGN ||--o{ I_MOVEMENT : ""
  C_CHANNEL ||--o{ C_CAMPAIGN : ""
```

14 more neighbour(s) not drawn.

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
| component | `org.adempiere.base` | read, insert |  |  |
| component | `org.adempiere.base.process` | read |  |  |

## Schema history

21 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_CAMPAIGN_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `create_index` |  | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.c_campaign.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
