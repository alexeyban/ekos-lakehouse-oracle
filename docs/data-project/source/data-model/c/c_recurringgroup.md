---
title: "C_RECURRINGGROUP"
order: 147
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.0036fd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_RECURRINGGROUP

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_RecurringGroup`, access level 3 - Client - Org.

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes | User who created this records |
| `c_recurringgroup_id` | Recurring Group | numeric(10,0) | PK | yes | Recurring Group |
| `c_recurringgroup_uu` | C_RecurringGroup_UU | character varying(36) |  |  | C_RecurringGroup_UU; default `NULL::character varying` |
| `description` | Description | character varying(255) |  |  | Optional short description of the record; default `NULL::character varying` |
| `help` | Comment/Help | character varying(2000) |  |  | Comment or Hint; default `NULL::character varying` |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `value` | Search Key | character varying(40) |  | yes | Search key for the record in the format required - must be unique |

values is given for 1 of 13 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `c_recurringgroup.c_recurringgroup_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | c_recurringgroup.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_recurringgroup.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | c_recurringgroup.createdby → ad_user.ad_user_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_RECURRING](../../../source/data-model/c/c_recurring.md) | c_recurring.c_recurringgroup_id → c_recurringgroup.c_recurringgroup_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ C_RECURRINGGROUP : ""
  AD_ORG ||--o{ C_RECURRINGGROUP : ""
  AD_USER ||--o{ C_RECURRINGGROUP : ""
  C_RECURRINGGROUP ||--o{ C_RECURRING : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

15 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HELP | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_RECURRINGGROUP_UU | IDEMPIERE-3862 |
| 2014-07-27T15:45 | i2.0z | `create_table` |  | IDEMPIERE-2100 |
| 2014-07-27T15:45 | i2.0z | `add_constraint` |  | IDEMPIERE-2100 |
| 2014-07-27T15:45 | i2.0z | `add_constraint` |  | IDEMPIERE-2100 |
| 2014-07-27T15:45 | i2.0z | `add_constraint` |  | IDEMPIERE-2100 |
| 2014-07-27T15:45 | i2.0z | `add_constraint` |  | IDEMPIERE-2100 |
| 2014-07-27T15:45 | i2.0z | `add_constraint` |  | IDEMPIERE-2100 |
| 2014-07-27T15:45 | i2.0z | `create_table` |  | IDEMPIERE-2100 |
| 2014-07-27T15:45 | i2.0z | `add_constraint` |  | IDEMPIERE-2100 |
| 2014-07-27T15:45 | i2.0z | `add_constraint` |  | IDEMPIERE-2100 |
| 2014-07-27T15:45 | i2.0z | `add_constraint` |  | IDEMPIERE-2100 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_recurringgroup.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
