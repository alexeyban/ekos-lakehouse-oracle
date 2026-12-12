---
title: "AD_WF_ACTIVITYAPPROVER"
order: 235
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.d4e532
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_WF_ACTIVITYAPPROVER

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_WF_ActivityApprover`, access level 7 - System - Client - Org.

## Columns

11 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_wf_activityapprover_id` | Workflow Activity Approver | numeric(10,0) | PK | yes | Workflow Activity Approver |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `ad_wf_activityapprover_uu` | AD_WF_ActivityApprover_UU | character varying(36) |  |  | AD_WF_ActivityApprover_UU; default `NULL::character varying` |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `ad_wf_activity_id` | Workflow Activity | numeric(10,0) | → [AD_WF_ACTIVITY](../../../source/data-model/ad/ad_wf_activity.md) | yes | Workflow Activity |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes | User within the system - Internal or Business Partner Contact |

values is given for 1 of 11 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `ad_wf_activityapprover.ad_wf_activityapprover_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_wf_activityapprover.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_WF_ACTIVITY](../../../source/data-model/ad/ad_wf_activity.md) | ad_wf_activityapprover.ad_wf_activity_id → ad_wf_activity.ad_wf_activity_id | CASCADE |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_USER ||--o{ AD_WF_ACTIVITYAPPROVER : ""
  AD_WF_ACTIVITY ||--o{ AD_WF_ACTIVITYAPPROVER : ""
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

31 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_WF_ACTIVITYAPPROVER_UU | IDEMPIERE-3862 |
| 2017-08-08T18:30 | i4.1 | `add_column` | UpdatedBy | IDEMPIERE-3446 |
| 2017-08-08T18:30 | i4.1 | `add_constraint` |  | IDEMPIERE-3446 |
| 2017-08-08T18:30 | i4.1 | `add_column` | CreatedBy | IDEMPIERE-3446 |
| 2017-08-08T18:30 | i4.1 | `add_column` | AD_Org_ID | IDEMPIERE-3446 |
| 2017-08-08T18:30 | i4.1 | `add_column` | IsActive | IDEMPIERE-3446 |
| 2017-08-08T18:30 | i4.1 | `add_constraint` |  | IDEMPIERE-3446 |
| 2017-08-08T18:30 | i4.1 | `add_constraint` |  | IDEMPIERE-3446 |
| 2017-08-08T18:30 | i4.1 | `add_column` | AD_WF_Activity_ID | IDEMPIERE-3446 |
| 2017-08-08T18:30 | i4.1 | `add_column` | AD_Client_ID | IDEMPIERE-3446 |
| 2017-08-08T18:30 | i4.1 | `add_constraint` |  | IDEMPIERE-3446 |
| 2017-08-08T18:30 | i4.1 | `create_index` |  | IDEMPIERE-3446 |
| 2017-08-08T18:30 | i4.1 | `add_column` | IsActive | IDEMPIERE-3446 |
| 2017-08-08T18:30 | i4.1 | `create_index` |  | IDEMPIERE-3446 |
| 2017-08-08T18:30 | i4.1 | `create_table` |  | IDEMPIERE-3446 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_wf_activityapprover.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
