---
title: "FACT_ACCT_SUMMARY"
order: 2
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.d15363
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# FACT_ACCT_SUMMARY

Area [FACT](../../../source/data-model/fact/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_Fact_Acct_Summary`, access level 3 - Client - Org.

## Columns

34 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_orgtrx_id` | Trx Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) |  | Performing or initiating organization; default `NULL::numeric` |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `account_id` | Account | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | yes | Account used |
| `amtacctcr` | Accounted Credit | numeric |  | yes | Accounted Credit Amount |
| `amtacctdr` | Accounted Debit | numeric |  | yes | Accounted Debit Amount |
| `c_acctschema_id` | Accounting Schema | numeric(10,0) | → [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | yes | Rules for accounting |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  | Business Activity; default `NULL::numeric` |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  | Identifies a Business Partner; default `NULL::numeric` |
| `c_campaign_id` | Campaign | numeric(10,0) | → [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  | Marketing Campaign; default `NULL::numeric` |
| `c_locfrom_id` | Location From | numeric(10,0) | → [C_LOCATION](../../../source/data-model/c/c_location.md) |  | Location that inventory was moved from; default `NULL::numeric` |
| `c_locto_id` | Location To | numeric(10,0) | → [C_LOCATION](../../../source/data-model/c/c_location.md) (code) |  | Location that inventory was moved to; default `NULL::numeric` |
| `c_period_id` | Period | numeric(10,0) | → [C_PERIOD](../../../source/data-model/c/c_period.md) | yes | Period of the Calendar |
| `c_projectphase_id` | Project Phase | numeric(10,0) | → [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) |  | Phase of a Project; default `NULL::numeric` |
| `c_projecttask_id` | Project Task | numeric(10,0) | → [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) |  | Actual Project Task in a Phase; default `NULL::numeric` |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  | Financial Project; default `NULL::numeric` |
| `c_salesregion_id` | Sales Region | numeric(10,0) | → [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) |  | Sales coverage region; default `NULL::numeric` |
| `c_subacct_id` | Sub Account | numeric(10,0) | → [C_SUBACCT](../../../source/data-model/c/c_subacct.md) |  | Sub account for Element Value; default `NULL::numeric` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `gl_budget_id` | Budget | numeric(10,0) | → [GL_BUDGET](../../../source/data-model/gl/gl_budget.md) |  | General Ledger Budget; default `NULL::numeric` |
| `isactive` | Active | character(1) |  | yes | The record is active in the system |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  | Product, Service, Item; default `NULL::numeric` |
| `pa_reportcube_id` | Report Cube | numeric(10,0) | → [PA_REPORTCUBE](../../../source/data-model/pa/pa_reportcube.md) | yes | Define reporting cube for pre-calculation of summary accounting data. |
| `postingtype` | Posting Type | character(1) |  | yes | The type of posted amount for the transaction |
| `qty` | Quantity | numeric |  | yes | Quantity |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `user1_id` | User Element List 1 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) (code) |  | User defined list element #1; default `NULL::numeric` |
| `user2_id` | User Element List 2 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) (code) |  | User defined list element #2; default `NULL::numeric` |
| `userelement1_id` | User Column 1 | numeric(10,0) |  |  | User defined accounting Element; default `NULL::numeric` |
| `userelement2_id` | User Column 2 | numeric(10,0) |  |  | User defined accounting Element; default `NULL::numeric` |
| `dateacct` | Account Date | timestamp without time zone |  |  | Accounting Date |
| `fact_acct_summary_uu` | Fact_Acct_Summary_UU | character varying(36) |  |  | Fact_Acct_Summary_UU; default `NULL::character varying` |

values is given for 2 of 34 rows only: `isactive` (`Y` yes, `N` no); `postingtype` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `fact_acct_summary.fact_acct_summary_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 16 rows).

| table | columns |
|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | fact_acct_summary.ad_orgtrx_id → ad_org.ad_org_id |
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | fact_acct_summary.c_acctschema_id → c_acctschema.c_acctschema_id |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | fact_acct_summary.c_activity_id → c_activity.c_activity_id |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | fact_acct_summary.c_bpartner_id → c_bpartner.c_bpartner_id |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | fact_acct_summary.c_campaign_id → c_campaign.c_campaign_id |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | fact_acct_summary.account_id → c_elementvalue.c_elementvalue_id |
| [C_LOCATION](../../../source/data-model/c/c_location.md) | fact_acct_summary.c_locfrom_id → c_location.c_location_id |
| [C_PERIOD](../../../source/data-model/c/c_period.md) | fact_acct_summary.c_period_id → c_period.c_period_id |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | fact_acct_summary.c_project_id → c_project.c_project_id |
| [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) | fact_acct_summary.c_projectphase_id → c_projectphase.c_projectphase_id |
| [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) | fact_acct_summary.c_projecttask_id → c_projecttask.c_projecttask_id |
| [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) | fact_acct_summary.c_salesregion_id → c_salesregion.c_salesregion_id |
| [C_SUBACCT](../../../source/data-model/c/c_subacct.md) | fact_acct_summary.c_subacct_id → c_subacct.c_subacct_id |
| [GL_BUDGET](../../../source/data-model/gl/gl_budget.md) | fact_acct_summary.gl_budget_id → gl_budget.gl_budget_id |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | fact_acct_summary.m_product_id → m_product.m_product_id |
| [PA_REPORTCUBE](../../../source/data-model/pa/pa_reportcube.md) | fact_acct_summary.pa_reportcube_id → pa_reportcube.pa_reportcube_id |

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

release: iD13 (all 15 rows).

tickets: IDEMPIERE-5598 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2024-05-14T13:59 | `add_constraint` |  |
| 2024-05-14T13:59 | `add_column` | CustomFieldText3 |
| 2024-05-14T13:59 | `add_column` | M_AttributeSetInstance_ID |
| 2024-05-14T13:59 | `add_constraint` |  |
| 2024-05-14T13:59 | `add_column` | C_Department_ID |
| 2024-05-14T13:59 | `add_constraint` |  |
| 2024-05-14T13:59 | `add_constraint` |  |
| 2024-05-14T13:59 | `add_column` | CustomFieldText3 |
| 2024-05-14T13:59 | `add_column` | A_Asset_ID |
| 2024-05-14T13:59 | `add_column` | C_Department_ID |
| 2024-05-14T13:59 | `add_column` | C_CostCenter_ID |
| 2024-05-14T13:59 | `add_column` | M_Warehouse_ID |
| 2024-05-14T13:59 | `add_constraint` |  |
| 2024-05-14T13:59 | `add_column` | CustomFieldText1 |
| 2024-05-14T13:59 | `add_constraint` |  |

## Open conflicts

explanation: unexplained (all 11 rows).

| type | attribute |
|---|---|
| `model_column_missing` | `columns.A_Asset_ID` |
| `model_column_missing` | `columns.C_Charge_ID` |
| `model_column_missing` | `columns.C_CostCenter_ID` |
| `model_column_missing` | `columns.C_Department_ID` |
| `model_column_missing` | `columns.C_Employee_ID` |
| `model_column_missing` | `columns.CustomFieldText1` |
| `model_column_missing` | `columns.CustomFieldText2` |
| `model_column_missing` | `columns.CustomFieldText3` |
| `model_column_missing` | `columns.CustomFieldText4` |
| `model_column_missing` | `columns.M_AttributeSetInstance_ID` |
| `model_column_missing` | `columns.M_Warehouse_ID` |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.fact_acct_summary.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
