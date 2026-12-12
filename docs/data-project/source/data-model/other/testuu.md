---
title: "TESTUU"
order: 4
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.1f237d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TESTUU

Area [OTHER](../../../source/data-model/other/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_TestUU`, access level 7 - System - Client - Org.

## Columns

12 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created |
| `createdby` | Created By | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes | User who created this records |
| `description` | Description | character varying(255) |  |  | Optional short description of the record; default `NULL::character varying` |
| `help` | Comment/Help | character varying(2000) |  |  | Comment or Hint; default `NULL::character varying` |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `testuu_uu` | Test UU | character varying(36) | PK | yes | Test UU; default `NULL::character varying` |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `value` | Search Key | character varying(40) |  |  | Search key for the record in the format required - must be unique; default `NULL::character varying` |

values is given for 1 of 12 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `testuu.testuu_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | testuu.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | testuu.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | testuu.createdby → ad_user.ad_user_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [TESTUUDET](../../../source/data-model/other/testuudet.md) | testuudet.alttestuu_uu → testuu.testuu_uu | NO ACTION |
| [TESTUU_TRL](../../../source/data-model/testuu/testuu_trl.md) | testuu_trl.testuu_uu → testuu.testuu_uu | CASCADE |

```mermaid
erDiagram
  AD_CLIENT ||--o{ TESTUU : ""
  AD_ORG ||--o{ TESTUU : ""
  AD_USER ||--o{ TESTUU : ""
  TESTUU ||--o{ TESTUUDET : ""
  TESTUU ||--o{ TESTUU_TRL : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Schema history

10 change(s); the latest:

release: iD11 (all 10 rows).

tickets: IDEMPIERE-5567 (all 10 rows).

| applied | operation |
|---|---|
| 2023-03-17T13:34 | `add_constraint` |
| 2023-03-17T13:34 | `add_constraint` |
| 2023-03-17T13:34 | `add_constraint` |
| 2023-03-17T13:34 | `add_constraint` |
| 2023-03-17T13:34 | `add_constraint` |
| 2023-03-17T13:34 | `create_table` |
| 2023-03-17T13:34 | `add_constraint` |
| 2023-03-17T13:34 | `add_constraint` |
| 2023-03-17T13:34 | `create_table` |
| 2023-03-17T13:34 | `add_constraint` |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.testuu.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
