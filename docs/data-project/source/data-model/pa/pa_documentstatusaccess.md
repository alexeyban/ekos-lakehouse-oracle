---
title: "PA_DOCUMENTSTATUSACCESS"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.ef3307
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# PA_DOCUMENTSTATUSACCESS

Area [PA](../../../source/data-model/pa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_PA_DocumentStatusAccess`, access level 7 - System - Client - Org.

## Columns

12 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `pa_documentstatusaccess_id` | Document Status Access | numeric(10,0) | PK | yes | Document Status Access |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `pa_documentstatusaccess_uu` | PA_DocumentStatusAccess_UU | character varying(36) |  |  | PA_DocumentStatusAccess_UU; default `NULL::character varying` |
| `ad_role_id` | Role | numeric(10,0) | → [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  | Responsibility Role; default `NULL::numeric` |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  | User within the system - Internal or Business Partner Contact; default `NULL::numeric` |
| `pa_documentstatus_id` | Document Status | numeric(10,0) | → [PA_DOCUMENTSTATUS](../../../source/data-model/pa/pa_documentstatus.md) |  | Document Status; default `NULL::numeric` |

values is given for 1 of 12 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `pa_documentstatusaccess.pa_documentstatusaccess_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | pa_documentstatusaccess.ad_role_id → ad_role.ad_role_id | CASCADE |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | pa_documentstatusaccess.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [PA_DOCUMENTSTATUS](../../../source/data-model/pa/pa_documentstatus.md) | pa_documentstatusaccess.pa_documentstatus_id → pa_documentstatus.pa_documentstatus_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_ROLE ||--o{ PA_DOCUMENTSTATUSACCESS : ""
  AD_USER ||--o{ PA_DOCUMENTSTATUSACCESS : ""
  PA_DOCUMENTSTATUS ||--o{ PA_DOCUMENTSTATUSACCESS : ""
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

34 change(s); the latest:

release: i8.2z (all 15 rows).

tickets: IDEMPIERE-4836 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2021-06-28T22:30 | `add_column` | PA_DocumentStatus_ID |
| 2021-06-28T22:30 | `add_column` | UpdatedBy |
| 2021-06-28T22:30 | `create_index` |  |
| 2021-06-28T22:30 | `add_column` | PA_DocumentStatusAccess_UU |
| 2021-06-28T22:30 | `add_column` | PA_DocumentStatus_ID |
| 2021-06-28T22:30 | `add_column` | CreatedBy |
| 2021-06-28T22:30 | `add_column` | CreatedBy |
| 2021-06-28T22:30 | `add_column` | AD_User_ID |
| 2021-06-28T22:30 | `create_index` |  |
| 2021-06-28T22:30 | `add_column` | AD_Org_ID |
| 2021-06-28T22:30 | `add_column` | UpdatedBy |
| 2021-06-28T22:30 | `add_column` | Updated |
| 2021-06-28T22:30 | `add_constraint` |  |
| 2021-06-28T22:30 | `add_column` | IsActive |
| 2021-06-28T22:30 | `add_column` | Updated |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.pa_documentstatusaccess.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
