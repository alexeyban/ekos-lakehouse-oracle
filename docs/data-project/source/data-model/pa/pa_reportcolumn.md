---
title: "PA_REPORTCOLUMN"
order: 20
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.f15c19
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# PA_REPORTCOLUMN

Area [PA](../../../source/data-model/pa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_PA_ReportColumn`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `pa_reportcolumn_id` | numeric(10,0) | PK | yes | Report Column |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `pa_reportcolumnset_id` | numeric(10,0) |  | yes | Report Column Set | [PA_REPORTCOLUMNSET](../../../source/data-model/pa/pa_reportcolumnset.md) |  |  |
| `name` | character varying(255) |  | yes | Name |  |  |  |
| `seqno` | numeric(10,0) |  | yes | Sequence |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `isprinted` | character(1) |  | yes | Printed |  |  |  |
| `postingtype` | character(1) |  | yes | Posting Type |  |  |  |
| `gl_budget_id` | numeric(10,0) |  |  | Budget | [GL_BUDGET](../../../source/data-model/gl/gl_budget.md) |  |  |
| `columntype` | character(1) |  | yes | Column Type |  |  |  |
| `relativeperiod` | numeric(10,0) |  |  | Relative Period |  |  |  |
| `currencytype` | character(1) |  |  | Currency Type |  |  |  |
| `calculationtype` | character(1) |  |  | Calculation |  |  |  |
| `amounttype` | character(2) |  |  |  |  |  |  |
| `c_currency_id` | numeric(10,0) |  |  | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `isadhocconversion` | character(1) |  |  | Ad hoc Conversion |  |  |  |
| `oper_1_id` | numeric(10,0) |  |  | Operand 1 | [PA_REPORTCOLUMN](../../../source/data-model/pa/pa_reportcolumn.md) |  |  |
| `oper_2_id` | numeric(10,0) |  |  | Operand 2 | [PA_REPORTCOLUMN](../../../source/data-model/pa/pa_reportcolumn.md) |  |  |
| `elementtype` | character(2) |  |  | Type |  |  |  |
| `org_id` | numeric(10,0) |  |  | Organization |  |  |  |
| `c_elementvalue_id` | numeric(10,0) |  |  | Account Element | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `c_project_id` | numeric(10,0) |  |  | Project | [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `m_product_id` | numeric(10,0) |  |  | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `c_campaign_id` | numeric(10,0) |  |  | Campaign | [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  |
| `c_location_id` | numeric(10,0) |  |  | Address | [C_LOCATION](../../../source/data-model/c/c_location.md) |  |  |
| `c_salesregion_id` | numeric(10,0) |  |  | Sales Region | [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) |  |  |
| `c_activity_id` | numeric(10,0) |  |  | Activity | [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  |
| `userelement1_id` | numeric(10,0) |  |  | User Column 1 |  |  |  |
| `userelement2_id` | numeric(10,0) |  |  | User Column 2 |  |  |  |
| `isincludenullsorg` | character(1) |  | yes | Include Nulls in Org |  |  |  |
| `isincludenullselementvalue` | character(1) |  | yes | Include Nulls in Account |  |  |  |
| `isincludenullsbpartner` | character(1) |  | yes | Include Nulls in BPartner |  |  |  |
| `isincludenullsproduct` | character(1) |  | yes | Include Nulls in Product |  |  |  |
| `isincludenullslocation` | character(1) |  | yes | Include Nulls in Location |  |  |  |
| `isincludenullsproject` | character(1) |  | yes | Include Nulls in Project |  |  |  |
| `isincludenullssalesregion` | character(1) |  | yes | Include Nulls in Sales Region |  |  |  |
| `isincludenullsactivity` | character(1) |  | yes | Include Nulls in Activity |  |  |  |
| `isincludenullscampaign` | character(1) |  | yes | Include Nulls in Campaign |  |  |  |
| `isincludenullsuserelement1` | character(1) |  | yes | Include Nulls in User Element 1 |  |  |  |
| `isincludenullsuserelement2` | character(1) |  | yes | Include Nulls in User Element 2 |  |  |  |
| `factor` | character(1) |  |  | Factor |  |  |  |
| `formatpattern` | character varying(22) |  |  | Format Pattern |  |  |  |
| `isincludenullsorgtrx` | character(1) |  | yes | Include Nulls in Org Trx |  |  |  |
| `ad_orgtrx_id` | numeric(10,0) |  |  | Trx Organization |  |  |  |
| `paperiodtype` | character(1) |  |  | Period Type |  |  |  |
| `paamounttype` | character(1) |  |  | Amount Type |  |  |  |
| `pa_reportcolumn_uu` | character varying(36) |  |  | PA_ReportColumn_UU |  |  |  |
| `oper_2_linename` | character varying(512) |  |  | Operand 2 Line Name |  |  |  |
| `isallowoppositesign` | character(1) |  |  | Allow Opposite Sign |  |  |  |
| `relativeperiodto` | numeric |  |  | Relative Period To |  |  |  |
| `roundfactor` | numeric(10,0) |  |  | Round Factor |  |  |  |
| `multiplier` | numeric |  |  | Multiplier |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `pa_reportcolumn.pa_reportcolumn_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcolumn.pa_reportcolumn_isadhocconversion_check` | `isadhocconversion = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcolumn.pa_reportcolumn_isallowoppositesign_check` | `isallowoppositesign = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcolumn.pa_reportcolumn_isincludenullsactivity_check` | `isincludenullsactivity = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcolumn.pa_reportcolumn_isincludenullsbpartner_check` | `isincludenullsbpartner = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcolumn.pa_reportcolumn_isincludenullscampaign_check` | `isincludenullscampaign = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcolumn.pa_reportcolumn_isincludenullselementvalue_check` | `isincludenullselementvalue = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcolumn.pa_reportcolumn_isincludenullslocation_check` | `isincludenullslocation = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcolumn.pa_reportcolumn_isincludenullsorg_check` | `isincludenullsorg = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcolumn.pa_reportcolumn_isincludenullsorgtrx_check` | `isincludenullsorgtrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcolumn.pa_reportcolumn_isincludenullsproduct_check` | `isincludenullsproduct = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcolumn.pa_reportcolumn_isincludenullsproject_check` | `isincludenullsproject = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcolumn.pa_reportcolumn_isincludenullssalesregion_check` | `isincludenullssalesregion = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcolumn.pa_reportcolumn_isincludenullsuserelement1_check` | `isincludenullsuserelement1 = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcolumn.pa_reportcolumn_isincludenullsuserelement2_check` | `isincludenullsuserelement2 = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcolumn.pa_reportcolumn_isprinted_check` | `isprinted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | pa_reportcolumn.org_id → ad_org.ad_org_id | NO ACTION |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | pa_reportcolumn.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | pa_reportcolumn.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | pa_reportcolumn.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | pa_reportcolumn.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | pa_reportcolumn.c_elementvalue_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_LOCATION](../../../source/data-model/c/c_location.md) | pa_reportcolumn.c_location_id → c_location.c_location_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | pa_reportcolumn.c_project_id → c_project.c_project_id | NO ACTION |
| [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) | pa_reportcolumn.c_salesregion_id → c_salesregion.c_salesregion_id | NO ACTION |
| [GL_BUDGET](../../../source/data-model/gl/gl_budget.md) | pa_reportcolumn.gl_budget_id → gl_budget.gl_budget_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | pa_reportcolumn.m_product_id → m_product.m_product_id | NO ACTION |
| [PA_REPORTCOLUMN](../../../source/data-model/pa/pa_reportcolumn.md) | pa_reportcolumn.oper_1_id → pa_reportcolumn.pa_reportcolumn_id | SET NULL |
| [PA_REPORTCOLUMNSET](../../../source/data-model/pa/pa_reportcolumnset.md) | pa_reportcolumn.pa_reportcolumnset_id → pa_reportcolumnset.pa_reportcolumnset_id | CASCADE |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [PA_REPORTCOLUMN](../../../source/data-model/pa/pa_reportcolumn.md) | pa_reportcolumn.oper_1_id → pa_reportcolumn.pa_reportcolumn_id | SET NULL |
| [PA_REPORTCOLUMN_TRL](../../../source/data-model/pa/pa_reportcolumn_trl.md) | pa_reportcolumn_trl.pa_reportcolumn_id → pa_reportcolumn.pa_reportcolumn_id | NO ACTION |

```mermaid
erDiagram
  AD_ORG ||--o{ PA_REPORTCOLUMN : ""
  C_ACTIVITY ||--o{ PA_REPORTCOLUMN : ""
  C_BPARTNER ||--o{ PA_REPORTCOLUMN : ""
  C_CAMPAIGN ||--o{ PA_REPORTCOLUMN : ""
  C_CURRENCY ||--o{ PA_REPORTCOLUMN : ""
  C_ELEMENTVALUE ||--o{ PA_REPORTCOLUMN : ""
  C_LOCATION ||--o{ PA_REPORTCOLUMN : ""
  C_PROJECT ||--o{ PA_REPORTCOLUMN : ""
  C_SALESREGION ||--o{ PA_REPORTCOLUMN : ""
  GL_BUDGET ||--o{ PA_REPORTCOLUMN : ""
  M_PRODUCT ||--o{ PA_REPORTCOLUMN : ""
  PA_REPORTCOLUMN ||--o{ PA_REPORTCOLUMN : ""
  PA_REPORTCOLUMN ||--o{ PA_REPORTCOLUMN_TRL : ""
  PA_REPORTCOLUMNSET ||--o{ PA_REPORTCOLUMN : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

61 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-10-11T17:20 | i9 | `add_column` | RoundFactor | IDEMPIERE-5445 |
| 2022-10-11T17:20 | i9 | `add_column` | Multiplier | IDEMPIERE-5445 |
| 2022-10-11T17:20 | i9 | `add_column` | Multiplier | IDEMPIERE-5445 |
| 2022-10-11T17:20 | i9 | `add_column` | RoundFactor | IDEMPIERE-5445 |
| 2022-03-26T18:37 | iD10 | `modify_column` | Name | IDEMPIERE-4550 |
| 2022-03-26T18:37 | iD10 | `modify_column` | Name | IDEMPIERE-4550 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.pa_reportcolumn.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
