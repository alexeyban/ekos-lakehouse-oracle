---
title: "C_REVENUERECOG_SERVICE"
order: 155
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.5c996b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_REVENUERECOG_SERVICE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_RevenueRecog_Service`, access level 3 - Client - Org.

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created |
| `createdby` | Created By | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes | User who created this records |
| `c_revenuerecognition_id` | Revenue Recognition | numeric(10,0) | → [C_REVENUERECOGNITION](../../../source/data-model/c/c_revenuerecognition.md) | yes | Method for recording revenue |
| `c_revenuerecog_service_id` | Revenue Recognition Service | numeric(10,0) | PK | yes | Revenue Recognition Service |
| `description` | Description | character varying(255) |  |  | Optional short description of the record; default `NULL::character varying` |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `line` | Line No | numeric(10,0) |  |  | Unique line for this document; default `NULL::numeric` |
| `percent` | Percent | numeric |  |  | Percentage |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `c_revenuerecog_service_uu` | C_RevenueRecog_Service_UU | character varying(36) |  |  | C_RevenueRecog_Service_UU; default `NULL::character varying` |

values is given for 1 of 13 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `c_revenuerecog_service.c_revenuerecog_service_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | c_revenuerecog_service.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_revenuerecog_service.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | c_revenuerecog_service.createdby → ad_user.ad_user_id | NO ACTION |
| [C_REVENUERECOGNITION](../../../source/data-model/c/c_revenuerecognition.md) | c_revenuerecog_service.c_revenuerecognition_id → c_revenuerecognition.c_revenuerecognition_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_REVENUERECOGNITION_RUN](../../../source/data-model/c/c_revenuerecognition_run.md) | c_revenuerecognition_run.c_revenuerecog_service_id → c_revenuerecog_service.c_revenuerecog_service_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ C_REVENUERECOG_SERVICE : ""
  AD_ORG ||--o{ C_REVENUERECOG_SERVICE : ""
  AD_USER ||--o{ C_REVENUERECOG_SERVICE : ""
  C_REVENUERECOGNITION ||--o{ C_REVENUERECOG_SERVICE : ""
  C_REVENUERECOG_SERVICE ||--o{ C_REVENUERECOGNITION_RUN : ""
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

18 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_REVENUERECOG_SERVICE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2018-11-27T19:28 | i6.1 | `add_constraint` |  |  |
| 2018-11-27T19:28 | i6.1 | `add_constraint` |  |  |
| 2018-11-27T19:28 | i6.1 | `add_constraint` |  |  |
| 2018-11-27T19:28 | i6.1 | `add_constraint` |  |  |
| 2018-11-27T19:28 | i6.1 | `create_table` |  |  |
| 2018-11-27T19:28 | i6.1 | `add_constraint` |  |  |
| 2018-11-27T19:28 | i6.1 | `add_constraint` |  |  |
| 2018-11-27T19:28 | i6.1 | `add_column` | C_RevenueRecog_Service_UU |  |
| 2018-11-27T19:28 | i6.1 | `add_constraint` |  |  |
| 2018-11-27T19:28 | i6.1 | `add_constraint` |  |  |
| 2018-11-27T19:28 | i6.1 | `create_table` |  |  |
| 2018-11-27T19:28 | i6.1 | `add_constraint` |  |  |
| 2018-11-27T19:28 | i6.1 | `add_constraint` |  |  |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_revenuerecog_service.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
