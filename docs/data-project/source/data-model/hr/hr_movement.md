---
title: "HR_MOVEMENT"
order: 13
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.1529f3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# HR_MOVEMENT

Area [HR](../../../source/data-model/hr/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_HR_Movement`, access level 3 - Client - Org.

## Columns

39 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `isregistered` | Registered | character(1) |  |  | `Y` yes, `N` no | The application is registered. |
| `hr_concept_category_id` | Payroll Concept Category | numeric(10,0) | → [HR_CONCEPT_CATEGORY](../../../source/data-model/hr/hr_concept_category.md) |  |  | Payroll Concept Category |
| `hr_process_id` | Payroll Process | numeric(10,0) | → [HR_PROCESS](../../../source/data-model/hr/hr_process.md) |  |  | Payroll Process |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner |
| `hr_concept_id` | Payroll Concept | numeric(10,0) | → [HR_CONCEPT](../../../source/data-model/hr/hr_concept.md) | yes |  | Payroll Concept |
| `columntype` | Column Type | character(1) |  |  | `A` Amount, `D` Date, `Q` Quantity, [1 more](#codes) | Column Type |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `hr_department_id` | Payroll Department | numeric(10,0) | → [HR_DEPARTMENT](../../../source/data-model/hr/hr_department.md) |  |  | Payroll Department |
| `hr_job_id` | Payroll Job | numeric(10,0) | → [HR_JOB](../../../source/data-model/hr/hr_job.md) |  |  | Payroll Job |
| `hr_movement_id` | Payroll Movement | numeric(10,0) | PK | yes |  | Payroll Movement |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `isprinted` | Printed | character(1) |  |  | `Y` yes, `N` no | Indicates if this document / line is printed |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed |
| `qty` | Quantity | numeric |  |  |  | Quantity |
| `servicedate` | Service date | timestamp without time zone |  |  |  | Date service was provided |
| `textmsg` | Text Message | character varying(255) |  |  |  | Text Message |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `validfrom` | Valid from | timestamp without time zone |  | yes |  | Valid from including this date (first day) |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `validto` | Valid to | timestamp without time zone |  |  |  | Valid to including this date (last day) |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `ad_rule_id` | Rule | numeric(10,0) | → [AD_RULE](../../../source/data-model/ad/ad_rule.md) |  |  | Rule |
| `amount` | Amount | numeric |  |  |  | Amount in a defined currency |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  | Business Activity |
| `c_campaign_id` | Campaign | numeric(10,0) | → [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  | Marketing Campaign |
| `ad_orgtrx_id` | Trx Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) |  |  | Performing or initiating organization |
| `c_projectphase_id` | Project Phase | numeric(10,0) | → [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) |  |  | Phase of a Project |
| `c_projecttask_id` | Project Task | numeric(10,0) | → [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) |  |  | Actual Project Task in a Phase |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  | Financial Project |
| `user1_id` | User Element List 1 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  | User defined list element #1 |
| `user2_id` | User Element List 2 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) (code) |  |  | User defined list element #2 |
| `pp_cost_collector_id` | Manufacturing Cost Collector | numeric(10,0) | → [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) |  |  | Manufacturing Cost Collector |
| `c_bp_group_id` | Business Partner Group | numeric(10,0) | → [C_BP_GROUP](../../../source/data-model/c/c_bp_group.md) |  |  | Business Partner Group; default `NULL::numeric` |
| `c_bp_bankaccount_id` | Partner Bank Account | numeric(10,0) | → [C_BP_BANKACCOUNT](../../../source/data-model/c/c_bp_bankaccount.md) |  |  | Bank Account of the Business Partner; default `NULL::numeric` |
| `accountsign` | Account Sign | character(1) |  |  | `C` Credit, `D` Debit, `N` Natural | Indicates the Natural Sign of the Account as a Debit or Credit; default `NULL::bpchar` |
| `hr_movement_uu` | HR_Movement_UU | character varying(36) |  |  |  | HR_Movement_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `hr_movement.hr_movement_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `hr_movement.hr_movement_isprinted_check` | `isprinted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `hr_movement.hr_movement_isregistered_check` | `isregistered = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `hr_movement.hr_movement_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 17 rows).

| table | columns |
|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | hr_movement.ad_orgtrx_id → ad_org.ad_org_id |
| [AD_RULE](../../../source/data-model/ad/ad_rule.md) | hr_movement.ad_rule_id → ad_rule.ad_rule_id |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | hr_movement.c_activity_id → c_activity.c_activity_id |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | hr_movement.c_bpartner_id → c_bpartner.c_bpartner_id |
| [C_BP_BANKACCOUNT](../../../source/data-model/c/c_bp_bankaccount.md) | hr_movement.c_bp_bankaccount_id → c_bp_bankaccount.c_bp_bankaccount_id |
| [C_BP_GROUP](../../../source/data-model/c/c_bp_group.md) | hr_movement.c_bp_group_id → c_bp_group.c_bp_group_id |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | hr_movement.c_campaign_id → c_campaign.c_campaign_id |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | hr_movement.user1_id → c_elementvalue.c_elementvalue_id |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | hr_movement.c_project_id → c_project.c_project_id |
| [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) | hr_movement.c_projectphase_id → c_projectphase.c_projectphase_id |
| [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) | hr_movement.c_projecttask_id → c_projecttask.c_projecttask_id |
| [HR_CONCEPT](../../../source/data-model/hr/hr_concept.md) | hr_movement.hr_concept_id → hr_concept.hr_concept_id |
| [HR_CONCEPT_CATEGORY](../../../source/data-model/hr/hr_concept_category.md) | hr_movement.hr_concept_category_id → hr_concept_category.hr_concept_category_id |
| [HR_DEPARTMENT](../../../source/data-model/hr/hr_department.md) | hr_movement.hr_department_id → hr_department.hr_department_id |
| [HR_JOB](../../../source/data-model/hr/hr_job.md) | hr_movement.hr_job_id → hr_job.hr_job_id |
| [HR_PROCESS](../../../source/data-model/hr/hr_process.md) | hr_movement.hr_process_id → hr_process.hr_process_id |
| [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) | hr_movement.pp_cost_collector_id → pp_cost_collector.pp_cost_collector_id |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| `I_HR_MOVEMENT` | i_hr_movement.hr_movement_id → hr_movement.hr_movement_id | NO ACTION |

```mermaid
erDiagram
  AD_ORG ||--o{ HR_MOVEMENT : ""
  AD_RULE ||--o{ HR_MOVEMENT : ""
  C_ACTIVITY ||--o{ HR_MOVEMENT : ""
  C_BPARTNER ||--o{ HR_MOVEMENT : ""
  C_BP_BANKACCOUNT ||--o{ HR_MOVEMENT : ""
  C_BP_GROUP ||--o{ HR_MOVEMENT : ""
  C_CAMPAIGN ||--o{ HR_MOVEMENT : ""
  C_ELEMENTVALUE ||--o{ HR_MOVEMENT : ""
  C_PROJECT ||--o{ HR_MOVEMENT : ""
  C_PROJECTPHASE ||--o{ HR_MOVEMENT : ""
  C_PROJECTTASK ||--o{ HR_MOVEMENT : ""
  HR_CONCEPT ||--o{ HR_MOVEMENT : ""
  HR_CONCEPT_CATEGORY ||--o{ HR_MOVEMENT : ""
  HR_DEPARTMENT ||--o{ HR_MOVEMENT : ""
  HR_JOB ||--o{ HR_MOVEMENT : ""
  HR_MOVEMENT ||--o{ I_HR_MOVEMENT : ""
  HR_PROCESS ||--o{ HR_MOVEMENT : ""
  PP_COST_COLLECTOR ||--o{ HR_MOVEMENT : ""
```

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `ACCOUNTSIGN` | `C` | Credit |
| `ACCOUNTSIGN` | `D` | Debit |
| `ACCOUNTSIGN` | `N` | Natural |
| `COLUMNTYPE` | `A` | Amount |
| `COLUMNTYPE` | `D` | Date |
| `COLUMNTYPE` | `Q` | Quantity |
| `COLUMNTYPE` | `T` | Text |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

55 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.hr_movement.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
