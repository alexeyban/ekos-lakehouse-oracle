---
title: "C_SERVICELEVELLINE"
order: 170
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.76278b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_SERVICELEVELLINE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_ServiceLevelLine`, access level 1 - Org.

## Columns

14 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_servicelevelline_id` | Service Level Line | numeric(10,0) | PK | yes |  | Product Revenue Recognition Service Level Line |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `c_servicelevel_id` | Service Level | numeric(10,0) | → [C_SERVICELEVEL](../../../source/data-model/c/c_servicelevel.md) | yes |  | Product Revenue Recognition Service Level |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `servicelevelprovided` | Quantity Provided | numeric |  | yes |  | Quantity of service or product provided |
| `servicedate` | Service date | timestamp without time zone |  | yes |  | Date service was provided |
| `processed` | Processed | character(1) |  |  | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `c_servicelevelline_uu` | C_ServiceLevelLine_UU | character varying(36) |  |  |  | C_ServiceLevelLine_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `c_servicelevelline.c_servicelevelline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_servicelevelline.c_servicelevelline_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_SERVICELEVEL](../../../source/data-model/c/c_servicelevel.md) | c_servicelevelline.c_servicelevel_id → c_servicelevel.c_servicelevel_id | CASCADE |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_SERVICELEVEL ||--o{ C_SERVICELEVELLINE : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Schema history

10 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_SERVICELEVELLINE_UU | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_servicelevelline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
