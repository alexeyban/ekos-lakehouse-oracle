---
title: "FACT_ACCT_SUMMARY"
order: 2
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.578dfd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# FACT_ACCT_SUMMARY

Area [FACT](../../../source/data-model/fact/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_Fact_Acct_Summary`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_orgtrx_id` | numeric(10,0) |  |  | Trx Organization |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `account_id` | numeric(10,0) |  | yes | Account | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `amtacctcr` | numeric |  | yes | Accounted Credit |  |  |  |
| `amtacctdr` | numeric |  | yes | Accounted Debit |  |  |  |
| `c_acctschema_id` | numeric(10,0) |  | yes | Accounting Schema | [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) |  |  |
| `c_activity_id` | numeric(10,0) |  |  | Activity | [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `c_campaign_id` | numeric(10,0) |  |  | Campaign | [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  |
| `c_locfrom_id` | numeric(10,0) |  |  | Location From | [C_LOCATION](../../../source/data-model/c/c_location.md) |  |  |
| `c_locto_id` | numeric(10,0) |  |  | Location To | [C_LOCATION](../../../source/data-model/c/c_location.md) |  |  |
| `c_period_id` | numeric(10,0) |  | yes | Period | [C_PERIOD](../../../source/data-model/c/c_period.md) |  |  |
| `c_projectphase_id` | numeric(10,0) |  |  | Project Phase | [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) |  |  |
| `c_projecttask_id` | numeric(10,0) |  |  | Project Task | [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) |  |  |
| `c_project_id` | numeric(10,0) |  |  | Project | [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  |
| `c_salesregion_id` | numeric(10,0) |  |  | Sales Region | [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) |  |  |
| `c_subacct_id` | numeric(10,0) |  |  | Sub Account | [C_SUBACCT](../../../source/data-model/c/c_subacct.md) |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `gl_budget_id` | numeric(10,0) |  |  | Budget | [GL_BUDGET](../../../source/data-model/gl/gl_budget.md) |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `m_product_id` | numeric(10,0) |  |  | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `pa_reportcube_id` | numeric(10,0) |  | yes | Report Cube | [PA_REPORTCUBE](../../../source/data-model/pa/pa_reportcube.md) |  |  |
| `postingtype` | character(1) |  | yes | Posting Type |  |  |  |
| `qty` | numeric |  | yes | Quantity |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `user1_id` | numeric(10,0) |  |  | User Element List 1 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `user2_id` | numeric(10,0) |  |  | User Element List 2 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `userelement1_id` | numeric(10,0) |  |  | User Column 1 |  |  |  |
| `userelement2_id` | numeric(10,0) |  |  | User Column 2 |  |  |  |
| `dateacct` | timestamp without time zone |  |  | Account Date |  |  |  |
| `fact_acct_summary_uu` | character varying(36) |  |  | Fact_Acct_Summary_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `fact_acct_summary.fact_acct_summary_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | fact_acct_summary.ad_orgtrx_id → ad_org.ad_org_id | NO ACTION |
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | fact_acct_summary.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | fact_acct_summary.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | fact_acct_summary.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | fact_acct_summary.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | fact_acct_summary.account_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_LOCATION](../../../source/data-model/c/c_location.md) | fact_acct_summary.c_locfrom_id → c_location.c_location_id | NO ACTION |
| [C_PERIOD](../../../source/data-model/c/c_period.md) | fact_acct_summary.c_period_id → c_period.c_period_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | fact_acct_summary.c_project_id → c_project.c_project_id | NO ACTION |
| [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) | fact_acct_summary.c_projectphase_id → c_projectphase.c_projectphase_id | NO ACTION |
| [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) | fact_acct_summary.c_projecttask_id → c_projecttask.c_projecttask_id | NO ACTION |
| [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) | fact_acct_summary.c_salesregion_id → c_salesregion.c_salesregion_id | NO ACTION |
| [C_SUBACCT](../../../source/data-model/c/c_subacct.md) | fact_acct_summary.c_subacct_id → c_subacct.c_subacct_id | NO ACTION |
| [GL_BUDGET](../../../source/data-model/gl/gl_budget.md) | fact_acct_summary.gl_budget_id → gl_budget.gl_budget_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | fact_acct_summary.m_product_id → m_product.m_product_id | NO ACTION |
| [PA_REPORTCUBE](../../../source/data-model/pa/pa_reportcube.md) | fact_acct_summary.pa_reportcube_id → pa_reportcube.pa_reportcube_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_ORG ||--o{ FACT_ACCT_SUMMARY : ""
  C_ACCTSCHEMA ||--o{ FACT_ACCT_SUMMARY : ""
  C_ACTIVITY ||--o{ FACT_ACCT_SUMMARY : ""
  C_BPARTNER ||--o{ FACT_ACCT_SUMMARY : ""
  C_CAMPAIGN ||--o{ FACT_ACCT_SUMMARY : ""
  C_ELEMENTVALUE ||--o{ FACT_ACCT_SUMMARY : ""
  C_LOCATION ||--o{ FACT_ACCT_SUMMARY : ""
  C_PERIOD ||--o{ FACT_ACCT_SUMMARY : ""
  C_PROJECT ||--o{ FACT_ACCT_SUMMARY : ""
  C_PROJECTPHASE ||--o{ FACT_ACCT_SUMMARY : ""
  C_PROJECTTASK ||--o{ FACT_ACCT_SUMMARY : ""
  C_SALESREGION ||--o{ FACT_ACCT_SUMMARY : ""
  C_SUBACCT ||--o{ FACT_ACCT_SUMMARY : ""
  GL_BUDGET ||--o{ FACT_ACCT_SUMMARY : ""
  M_PRODUCT ||--o{ FACT_ACCT_SUMMARY : ""
  PA_REPORTCUBE ||--o{ FACT_ACCT_SUMMARY : ""
```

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
| component | `org.adempiere.base` | read |  |  |

## Schema history

87 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | CustomFieldText3 | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | M_AttributeSetInstance_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | CustomFieldText3 | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | A_Asset_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | M_Warehouse_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | CustomFieldText1 | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.A_Asset_ID` | unexplained |
| `model_column_missing` | `columns.C_Charge_ID` | unexplained |
| `model_column_missing` | `columns.C_CostCenter_ID` | unexplained |
| `model_column_missing` | `columns.C_Department_ID` | unexplained |
| `model_column_missing` | `columns.C_Employee_ID` | unexplained |
| `model_column_missing` | `columns.CustomFieldText1` | unexplained |
| `model_column_missing` | `columns.CustomFieldText2` | unexplained |
| `model_column_missing` | `columns.CustomFieldText3` | unexplained |
| `model_column_missing` | `columns.CustomFieldText4` | unexplained |
| `model_column_missing` | `columns.M_AttributeSetInstance_ID` | unexplained |
| `model_column_missing` | `columns.M_Warehouse_ID` | unexplained |

## Notes

<!-- ekos:manual id="table.fact_acct_summary.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
