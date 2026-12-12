---
title: "AD_WF_RESPONSIBLE"
order: 246
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.e0b496
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_WF_RESPONSIBLE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_WF_Responsible`, access level 6 - System - Client.

## Columns

15 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_wf_responsible_id` | Workflow Responsible | numeric(10,0) | PK | yes |  | Responsible for Workflow Execution |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `responsibletype` | Responsible Type | character(1) |  | yes | `H` Human, `M` Manual, `O` Organization, [2 more](#codes) | Type of the Responsibility for a workflow |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact |
| `ad_role_id` | Role | numeric(10,0) | → [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  |  | Responsibility Role |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes |  | Dictionary Entity Type; Determines ownership and synchronization; default `'D'::character varying` |
| `ad_wf_responsible_uu` | AD_WF_Responsible_UU | character varying(36) |  |  |  | AD_WF_Responsible_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_wf_responsible.ad_wf_responsible_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_wf_responsible.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_wf_responsible.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | ad_wf_responsible.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_wf_responsible.ad_user_id → ad_user.ad_user_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_WF_ACTIVITY](../../../source/data-model/ad/ad_wf_activity.md) | ad_wf_activity.ad_wf_responsible_id → ad_wf_responsible.ad_wf_responsible_id | SET NULL |
| [AD_WF_EVENTAUDIT](../../../source/data-model/ad/ad_wf_eventaudit.md) | ad_wf_eventaudit.ad_wf_responsible_id → ad_wf_responsible.ad_wf_responsible_id | NO ACTION |
| [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | ad_wf_node.ad_wf_responsible_id → ad_wf_responsible.ad_wf_responsible_id | NO ACTION |
| [AD_WF_PROCESS](../../../source/data-model/ad/ad_wf_process.md) | ad_wf_process.ad_wf_responsible_id → ad_wf_responsible.ad_wf_responsible_id | NO ACTION |
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | ad_workflow.ad_wf_responsible_id → ad_wf_responsible.ad_wf_responsible_id | NO ACTION |
| [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) | pp_order_node.ad_wf_responsible_id → ad_wf_responsible.ad_wf_responsible_id | NO ACTION |
| [PP_ORDER_WORKFLOW](../../../source/data-model/pp/pp_order_workflow.md) | pp_order_workflow.ad_wf_responsible_id → ad_wf_responsible.ad_wf_responsible_id | NO ACTION |

```mermaid
erDiagram
  AD_ENTITYTYPE ||--o{ AD_WF_RESPONSIBLE : ""
  AD_ORG ||--o{ AD_WF_RESPONSIBLE : ""
  AD_ROLE ||--o{ AD_WF_RESPONSIBLE : ""
  AD_USER ||--o{ AD_WF_RESPONSIBLE : ""
  AD_WF_RESPONSIBLE ||--o{ AD_WF_ACTIVITY : ""
  AD_WF_RESPONSIBLE ||--o{ AD_WF_EVENTAUDIT : ""
  AD_WF_RESPONSIBLE ||--o{ AD_WF_NODE : ""
  AD_WF_RESPONSIBLE ||--o{ AD_WF_PROCESS : ""
  AD_WF_RESPONSIBLE ||--o{ AD_WORKFLOW : ""
  AD_WF_RESPONSIBLE ||--o{ PP_ORDER_NODE : ""
  AD_WF_RESPONSIBLE ||--o{ PP_ORDER_WORKFLOW : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `RESPONSIBLETYPE` | `H` | Human |
| `RESPONSIBLETYPE` | `M` | Manual |
| `RESPONSIBLETYPE` | `O` | Organization |
| `RESPONSIBLETYPE` | `R` | Role |
| `RESPONSIBLETYPE` | `S` | System Resource |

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

26 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-02-02T09:15 | iD13 | `add_column` | Override_ID | IDEMPIERE-6028 |
| 2024-02-02T09:15 | iD13 | `add_constraint` |  | IDEMPIERE-6028 |
| 2024-02-02T09:15 | iD13 | `add_column` | Override_ID | IDEMPIERE-6028 |
| 2024-02-02T09:15 | iD13 | `add_constraint` |  | IDEMPIERE-6028 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.AD_Role_ID.nullable` | unexplained |
| `model_column_missing` | `columns.Override_ID` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_wf_responsible.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
