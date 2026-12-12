---
title: "AD_REPLICATION"
order: 145
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.59bbeb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_REPLICATION

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Replication`, access level 6 - System - Client.

## Columns

24 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_replication_id` | Replication | numeric(10,0) | PK | yes |  | Data Replication Target |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `hostaddress` | Host Address | character varying(60) |  | yes |  | Host Address URL or DNS; ⚠️ may hold personal data (postal address) |
| `hostport` | Host port | numeric(10,0) |  | yes |  | Host Communication Port |
| `ad_replicationstrategy_id` | Replication Strategy | numeric(10,0) | → [AD_REPLICATIONSTRATEGY](../../../source/data-model/ad/ad_replicationstrategy.md) | yes |  | Data Replication Strategy |
| `isrmioverhttp` | Tunnel via HTTP | character(1) |  | yes | `Y` yes, `N` no | Connect to Server via HTTP Tunnel; default `'Y'::bpchar` |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `idrangestart` | ID Range Start | numeric |  |  |  | Start of the ID Range used |
| `idrangeend` | ID Range End | numeric |  |  |  | End if the ID Range used |
| `remote_client_id` | Remote Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) |  |  | Remote Tenant to be used to replicate / synchronize data with. |
| `remote_org_id` | Remote Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) |  |  | Remote Organization to be used to replicate / synchronize data with. |
| `prefix` | Prefix | character varying(10) |  |  |  | Prefix before the sequence number |
| `suffix` | Suffix | character varying(10) |  |  |  | Suffix after the number |
| `datelastrun` | Date Last Run | timestamp without time zone |  |  |  | Date the process was last run. |
| `ad_replication_uu` | AD_Replication_UU | character varying(36) |  |  |  | AD_Replication_UU; default `NULL::character varying` |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_replication.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
