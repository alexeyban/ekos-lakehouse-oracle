---
title: "PA_DOCUMENTSTATUSACCESS"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6b2347
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# PA_DOCUMENTSTATUSACCESS

Area [PA](../../../source/data-model/pa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_PA_DocumentStatusAccess`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `pa_documentstatusaccess_id` | numeric(10,0) | PK | yes | Document Status Access |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `pa_documentstatusaccess_uu` | character varying(36) |  |  | PA_DocumentStatusAccess_UU |  |  |  |
| `ad_role_id` | numeric(10,0) |  |  | Role | [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `pa_documentstatus_id` | numeric(10,0) |  |  | Document Status | [PA_DOCUMENTSTATUS](../../../source/data-model/pa/pa_documentstatus.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2021-06-28T22:30 | i8.2z | `add_column` | PA_DocumentStatus_ID | IDEMPIERE-4836 |
| 2021-06-28T22:30 | i8.2z | `add_column` | UpdatedBy | IDEMPIERE-4836 |
| 2021-06-28T22:30 | i8.2z | `create_index` |  | IDEMPIERE-4836 |
| 2021-06-28T22:30 | i8.2z | `add_column` | PA_DocumentStatusAccess_UU | IDEMPIERE-4836 |
| 2021-06-28T22:30 | i8.2z | `add_column` | PA_DocumentStatus_ID | IDEMPIERE-4836 |
| 2021-06-28T22:30 | i8.2z | `add_column` | CreatedBy | IDEMPIERE-4836 |
| 2021-06-28T22:30 | i8.2z | `add_column` | CreatedBy | IDEMPIERE-4836 |
| 2021-06-28T22:30 | i8.2z | `add_column` | AD_User_ID | IDEMPIERE-4836 |
| 2021-06-28T22:30 | i8.2z | `create_index` |  | IDEMPIERE-4836 |
| 2021-06-28T22:30 | i8.2z | `add_column` | AD_Org_ID | IDEMPIERE-4836 |
| 2021-06-28T22:30 | i8.2z | `add_column` | UpdatedBy | IDEMPIERE-4836 |
| 2021-06-28T22:30 | i8.2z | `add_column` | Updated | IDEMPIERE-4836 |
| 2021-06-28T22:30 | i8.2z | `add_constraint` |  | IDEMPIERE-4836 |
| 2021-06-28T22:30 | i8.2z | `add_column` | IsActive | IDEMPIERE-4836 |
| 2021-06-28T22:30 | i8.2z | `add_column` | Updated | IDEMPIERE-4836 |

## Notes

<!-- ekos:manual id="table.pa_documentstatusaccess.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
