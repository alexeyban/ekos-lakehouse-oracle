---
title: "HR_MOVEMENT"
order: 13
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.b36b91
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# HR_MOVEMENT

Area [HR](../../../source/data-model/hr/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_HR_Movement`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `isregistered` | character(1) |  |  | Registered |  |  |  |
| `hr_concept_category_id` | numeric(10,0) |  |  | Payroll Concept Category | [HR_CONCEPT_CATEGORY](../../../source/data-model/hr/hr_concept_category.md) |  |  |
| `hr_process_id` | numeric(10,0) |  |  | Payroll Process | [HR_PROCESS](../../../source/data-model/hr/hr_process.md) |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `hr_concept_id` | numeric(10,0) |  | yes | Payroll Concept | [HR_CONCEPT](../../../source/data-model/hr/hr_concept.md) |  |  |
| `columntype` | character(1) |  |  | Column Type |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `hr_department_id` | numeric(10,0) |  |  | Payroll Department | [HR_DEPARTMENT](../../../source/data-model/hr/hr_department.md) |  |  |
| `hr_job_id` | numeric(10,0) |  |  | Payroll Job | [HR_JOB](../../../source/data-model/hr/hr_job.md) |  |  |
| `hr_movement_id` | numeric(10,0) | PK | yes | Payroll Movement |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `isprinted` | character(1) |  |  | Printed |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `qty` | numeric |  |  | Quantity |  |  |  |
| `servicedate` | timestamp without time zone |  |  | Service date |  |  |  |
| `textmsg` | character varying(255) |  |  | Text Message |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `validfrom` | timestamp without time zone |  | yes | Valid from |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `validto` | timestamp without time zone |  |  | Valid to |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_rule_id` | numeric(10,0) |  |  | Rule | [AD_RULE](../../../source/data-model/ad/ad_rule.md) |  |  |
| `amount` | numeric |  |  | Amount |  |  |  |
| `c_activity_id` | numeric(10,0) |  |  | Activity | [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  |
| `c_campaign_id` | numeric(10,0) |  |  | Campaign | [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  |
| `ad_orgtrx_id` | numeric(10,0) |  |  | Trx Organization |  |  |  |
| `c_projectphase_id` | numeric(10,0) |  |  | Project Phase | [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) |  |  |
| `c_projecttask_id` | numeric(10,0) |  |  | Project Task | [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) |  |  |
| `c_project_id` | numeric(10,0) |  |  | Project | [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  |
| `user1_id` | numeric(10,0) |  |  | User Element List 1 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `user2_id` | numeric(10,0) |  |  | User Element List 2 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `pp_cost_collector_id` | numeric(10,0) |  |  | Manufacturing Cost Collector | [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) |  |  |
| `c_bp_group_id` | numeric(10,0) |  |  | Business Partner Group | [C_BP_GROUP](../../../source/data-model/c/c_bp_group.md) |  |  |
| `c_bp_bankaccount_id` | numeric(10,0) |  |  | Partner Bank Account | [C_BP_BANKACCOUNT](../../../source/data-model/c/c_bp_bankaccount.md) |  |  |
| `accountsign` | character(1) |  |  | Account Sign |  |  |  |
| `hr_movement_uu` | character varying(36) |  |  | HR_Movement_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `hr_movement.hr_movement_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `hr_movement.hr_movement_isprinted_check` | `isprinted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `hr_movement.hr_movement_isregistered_check` | `isregistered = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `hr_movement.hr_movement_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | hr_movement.ad_orgtrx_id → ad_org.ad_org_id | NO ACTION |
| [AD_RULE](../../../source/data-model/ad/ad_rule.md) | hr_movement.ad_rule_id → ad_rule.ad_rule_id | NO ACTION |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | hr_movement.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | hr_movement.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_BP_BANKACCOUNT](../../../source/data-model/c/c_bp_bankaccount.md) | hr_movement.c_bp_bankaccount_id → c_bp_bankaccount.c_bp_bankaccount_id | NO ACTION |
| [C_BP_GROUP](../../../source/data-model/c/c_bp_group.md) | hr_movement.c_bp_group_id → c_bp_group.c_bp_group_id | NO ACTION |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | hr_movement.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | hr_movement.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | hr_movement.c_project_id → c_project.c_project_id | NO ACTION |
| [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) | hr_movement.c_projectphase_id → c_projectphase.c_projectphase_id | NO ACTION |
| [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) | hr_movement.c_projecttask_id → c_projecttask.c_projecttask_id | NO ACTION |
| [HR_CONCEPT](../../../source/data-model/hr/hr_concept.md) | hr_movement.hr_concept_id → hr_concept.hr_concept_id | NO ACTION |
| [HR_CONCEPT_CATEGORY](../../../source/data-model/hr/hr_concept_category.md) | hr_movement.hr_concept_category_id → hr_concept_category.hr_concept_category_id | NO ACTION |
| [HR_DEPARTMENT](../../../source/data-model/hr/hr_department.md) | hr_movement.hr_department_id → hr_department.hr_department_id | NO ACTION |
| [HR_JOB](../../../source/data-model/hr/hr_job.md) | hr_movement.hr_job_id → hr_job.hr_job_id | NO ACTION |
| [HR_PROCESS](../../../source/data-model/hr/hr_process.md) | hr_movement.hr_process_id → hr_process.hr_process_id | NO ACTION |
| [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) | hr_movement.pp_cost_collector_id → pp_cost_collector.pp_cost_collector_id | NO ACTION |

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

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

55 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.hr_movement.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
