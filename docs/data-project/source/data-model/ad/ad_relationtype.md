---
title: "AD_RELATIONTYPE"
order: 144
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.c9a1df
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_RELATIONTYPE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_RelationType`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_reference_source_id` | numeric(10,0) |  |  | Source Reference | [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |  |  |
| `ad_reference_target_id` | numeric(10,0) |  |  | Target Reference | [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |  |  |
| `ad_relationtype_id` | numeric(10,0) | PK | yes | Relation Type |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `isdirected` | character(1) |  | yes | Directed |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `role_source` | character varying(50) |  |  | Source Role |  |  |  |
| `role_target` | character varying(50) |  |  | Target Role |  |  |  |
| `type` | character(1) |  | yes | Type |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_relationtype_uu` | character varying(36) |  |  | AD_RelationType_UU |  |  |  |
| `entitytype` | character varying(40) |  |  | Entity Type |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_relationtype.ad_relationtype_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_relationtype.ad_relationtype_isdirected_check` | `isdirected = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_relationtype.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) | ad_relationtype.ad_reference_source_id → ad_reference.ad_reference_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_ENTITYTYPE ||--o{ AD_RELATIONTYPE : ""
  AD_REFERENCE ||--o{ AD_RELATIONTYPE : ""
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

35 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-09-16T16:00 | i7.1z | `add_constraint` |  | IDEMPIERE-3336 |
| 2020-09-16T16:00 | i7.1z | `add_constraint` |  | IDEMPIERE-3336 |
| 2020-09-16T16:00 | i7.1z | `add_column` | EntityType | IDEMPIERE-3336 |
| 2020-09-16T16:00 | i7.1z | `add_column` | EntityType | IDEMPIERE-3336 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_5_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.EntityType.nullable` | unexplained |

## Notes

<!-- ekos:manual id="table.ad_relationtype.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
