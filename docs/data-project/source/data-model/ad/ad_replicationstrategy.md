---
title: "AD_REPLICATIONSTRATEGY"
order: 147
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.897fd7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_REPLICATIONSTRATEGY

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_ReplicationStrategy`, access level 6 - System - Client.

## Columns

15 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_replicationstrategy_id` | Replication Strategy | numeric(10,0) | PK | yes | Data Replication Strategy |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  | Comment or Hint |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes | Dictionary Entity Type; Determines ownership and synchronization; default `'D'::character varying` |
| `exp_processor_id` | Export Processor | numeric(10,0) | → [EXP_PROCESSOR](../../../source/data-model/exp/exp_processor.md) |  | Export Processor |
| `value` | Search Key | character varying(40) |  |  | Search key for the record in the format required - must be unique |
| `ad_replicationstrategy_uu` | AD_ReplicationStrategy_UU | character varying(36) |  |  | AD_ReplicationStrategy_UU; default `NULL::character varying` |

values is given for 1 of 15 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `ad_replicationstrategy.ad_replicationstrategy_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_replicationstrategy.entitytype → ad_entitytype.entitytype | NO ACTION |
| [EXP_PROCESSOR](../../../source/data-model/exp/exp_processor.md) | ad_replicationstrategy.exp_processor_id → exp_processor.exp_processor_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_client.ad_replicationstrategy_id → ad_replicationstrategy.ad_replicationstrategy_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_org.ad_replicationstrategy_id → ad_replicationstrategy.ad_replicationstrategy_id | NO ACTION |
| [AD_REPLICATION](../../../source/data-model/ad/ad_replication.md) | ad_replication.ad_replicationstrategy_id → ad_replicationstrategy.ad_replicationstrategy_id | NO ACTION |
| [AD_REPLICATIONTABLE](../../../source/data-model/ad/ad_replicationtable.md) | ad_replicationtable.ad_replicationstrategy_id → ad_replicationstrategy.ad_replicationstrategy_id | NO ACTION |

```mermaid
erDiagram
  AD_ENTITYTYPE ||--o{ AD_REPLICATIONSTRATEGY : ""
  AD_REPLICATIONSTRATEGY ||--o{ AD_CLIENT : ""
  AD_REPLICATIONSTRATEGY ||--o{ AD_ORG : ""
  AD_REPLICATIONSTRATEGY ||--o{ AD_REPLICATION : ""
  AD_REPLICATIONSTRATEGY ||--o{ AD_REPLICATIONTABLE : ""
  EXP_PROCESSOR ||--o{ AD_REPLICATIONSTRATEGY : ""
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
| component | `org.adempiere.replication` | read |  |  |

## Schema history

26 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HELP | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_replicationstrategy.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
