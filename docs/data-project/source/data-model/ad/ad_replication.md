---
title: "AD_REPLICATION"
order: 145
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.412b51
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_REPLICATION

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Replication`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_replication_id` | numeric(10,0) | PK | yes | Replication |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `hostaddress` | character varying(60) |  | yes | Host Address |  |  |  |
| `hostport` | numeric(10,0) |  | yes | Host port |  |  |  |
| `ad_replicationstrategy_id` | numeric(10,0) |  | yes | Replication Strategy | [AD_REPLICATIONSTRATEGY](../../../source/data-model/ad/ad_replicationstrategy.md) |  |  |
| `isrmioverhttp` | character(1) |  | yes | Tunnel via HTTP |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `idrangestart` | numeric |  |  | ID Range Start |  |  |  |
| `idrangeend` | numeric |  |  | ID Range End |  |  |  |
| `remote_client_id` | numeric(10,0) |  |  | Remote Tenant |  |  |  |
| `remote_org_id` | numeric(10,0) |  |  | Remote Organization |  |  |  |
| `prefix` | character varying(10) |  |  | Prefix |  |  |  |
| `suffix` | character varying(10) |  |  | Suffix |  |  |  |
| `datelastrun` | timestamp without time zone |  |  | Date Last Run |  |  |  |
| `ad_replication_uu` | character varying(36) |  |  | AD_Replication_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_replication.ad_replication_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_replication.remote_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_replication.remote_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_REPLICATIONSTRATEGY](../../../source/data-model/ad/ad_replicationstrategy.md) | ad_replication.ad_replicationstrategy_id → ad_replicationstrategy.ad_replicationstrategy_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_REPLICATION_RUN](../../../source/data-model/ad/ad_replication_run.md) | ad_replication_run.ad_replication_id → ad_replication.ad_replication_id | CASCADE |

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_REPLICATION : ""
  AD_ORG ||--o{ AD_REPLICATION : ""
  AD_REPLICATION ||--o{ AD_REPLICATION_RUN : ""
  AD_REPLICATIONSTRATEGY ||--o{ AD_REPLICATION : ""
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
| component | `org.adempiere.base.process` | read |  |  |

## Schema history

33 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_REPLICATION_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_7_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HOSTADDRESS | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.Remote_Client_ID.nullable` | unexplained |
| `mandatory_but_nullable` | `columns.Remote_Org_ID.nullable` | unexplained |

## Notes

<!-- ekos:manual id="table.ad_replication.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
