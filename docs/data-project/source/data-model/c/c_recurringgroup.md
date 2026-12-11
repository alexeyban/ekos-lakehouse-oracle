---
title: "C_RECURRINGGROUP"
order: 147
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.74e74e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_RECURRINGGROUP

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_RecurringGroup`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `c_recurringgroup_id` | numeric(10,0) | PK | yes | Recurring Group |  |  |  |
| `c_recurringgroup_uu` | character varying(36) |  |  | C_RecurringGroup_UU |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `value` | character varying(40) |  | yes | Search Key |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.c_recurringgroup.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
