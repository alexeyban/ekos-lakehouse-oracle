---
title: "AD_PINSTANCE"
order: 107
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.552e5f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_PINSTANCE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_PInstance`, access level 6 - System - Client.

## Columns

26 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_pinstance_id` | Process Instance | numeric(10,0) | PK | yes |  | Instance of the process |
| `ad_process_id` | Process | numeric(10,0) | → [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | yes |  | Process or Report |
| `record_id` | Record ID | numeric(10,0) |  | yes |  | Direct internal record ID |
| `isprocessing` | Processing | character(1) |  | yes | `Y` yes, `N` no | Processing; default `'N'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `result` | Result | numeric(10,0) |  |  |  | Result of the action taken |
| `errormsg` | Error Msg | character varying(2000) |  |  |  | Error Msg |
| `ad_client_id` | Tenant | numeric(10,0) |  |  |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  |  |  | Organizational entity within tenant |
| `createdby` | Created By | numeric(10,0) |  |  |  | User who created this records |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `isactive` | Active | character(1) |  |  | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `ad_pinstance_uu` | AD_PInstance_UU | character varying(36) |  |  |  | AD_PInstance_UU; default `NULL::character varying` |
| `isrunasjob` | Run as Job | character(1) |  |  | `Y` yes, `N` no | Run as Job; default `'N'::bpchar` |
| `notificationtype` | Notification Type | character varying(2) |  |  | `B` EMail+Notice, `E` EMail, `N` Notice, [1 more](#codes) | Type of Notifications; default `NULL::character varying` |
| `name` | Name | character varying(60) |  |  |  | Alphanumeric identifier of the entity; default `NULL::character varying` |
| `reporttype` | Report Type | character varying(5) |  |  |  | Report Type; default `NULL::character varying` |
| `ad_printformat_id` | Print Format | numeric(10,0) | → [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) |  |  | Data Print Format; default `NULL::numeric` |
| `issummary` | Summary Level | character(1) |  |  | `Y` yes, `N` no | This is a summary entity; default `NULL::bpchar` |
| `ad_language_id` | Language ID | numeric(10,0) | → [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) |  |  | Language ID; default `NULL::numeric` |
| `ad_session_id` | Session | numeric(10,0) | → [AD_SESSION](../../../source/data-model/ad/ad_session.md) |  |  | User Session Online or Web; default `NULL::numeric` |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  | Database Table information; default `NULL::numeric` |
| `record_uu` | Record UUID | character varying(36) |  |  |  | Record UUID; default `NULL::character varying` |
| `jsondata` | JSON Data | json |  |  |  | The json field stores json data. |

## Check constraints

| name | expression |
|---|---|
| `ad_pinstance.ad_pinstance_isprocessing_check` | `isprocessing = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_pinstance.ad_pinstance_issummary_check` | `issummary = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 6 rows).

| table | columns |
|---|---|
| [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) | ad_pinstance.ad_language_id → ad_language.ad_language_id |
| [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | ad_pinstance.ad_printformat_id → ad_printformat.ad_printformat_id |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_pinstance.ad_process_id → ad_process.ad_process_id |
| [AD_SESSION](../../../source/data-model/ad/ad_session.md) | ad_pinstance.ad_session_id → ad_session.ad_session_id |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_pinstance.ad_table_id → ad_table.ad_table_id |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_pinstance.ad_user_id → ad_user.ad_user_id |

**Declared — referenced by**

on delete: CASCADE (all 12 rows).

| table | columns |
|---|---|
| `AD_PINSTANCE_LOG` | ad_pinstance_log.ad_pinstance_id → ad_pinstance.ad_pinstance_id |
| [AD_PINSTANCE_PARA](../../../source/data-model/ad/ad_pinstance_para.md) | ad_pinstance_para.ad_pinstance_id → ad_pinstance.ad_pinstance_id |
| [AD_VERIFYMIGRATION](../../../source/data-model/ad/ad_verifymigration.md) | ad_verifymigration.ad_pinstance_id → ad_pinstance.ad_pinstance_id |
| `T_AGING` | t_aging.ad_pinstance_id → ad_pinstance.ad_pinstance_id |
| `T_INVENTORYVALUE` | t_inventoryvalue.ad_pinstance_id → ad_pinstance.ad_pinstance_id |
| `T_INVOICEGL` | t_invoicegl.ad_pinstance_id → ad_pinstance.ad_pinstance_id |
| `T_REPLENISH` | t_replenish.ad_pinstance_id → ad_pinstance.ad_pinstance_id |
| `T_REPORT` | t_report.ad_pinstance_id → ad_pinstance.ad_pinstance_id |
| `T_REPORTSTATEMENT` | t_reportstatement.ad_pinstance_id → ad_pinstance.ad_pinstance_id |
| `T_SPOOL` | t_spool.ad_pinstance_id → ad_pinstance.ad_pinstance_id |
| `T_TRANSACTION` | t_transaction.ad_pinstance_id → ad_pinstance.ad_pinstance_id |
| `T_TRIALBALANCE` | t_trialbalance.ad_pinstance_id → ad_pinstance.ad_pinstance_id |

```mermaid
erDiagram
  AD_LANGUAGE ||--o{ AD_PINSTANCE : ""
  AD_PINSTANCE ||--o{ AD_PINSTANCE_LOG : ""
  AD_PINSTANCE ||--o{ AD_PINSTANCE_PARA : ""
  AD_PINSTANCE ||--o{ AD_VERIFYMIGRATION : ""
  AD_PINSTANCE ||--o{ T_AGING : ""
  AD_PINSTANCE ||--o{ T_INVENTORYVALUE : ""
  AD_PINSTANCE ||--o{ T_INVOICEGL : ""
  AD_PINSTANCE ||--o{ T_REPLENISH : ""
  AD_PINSTANCE ||--o{ T_REPORT : ""
  AD_PINSTANCE ||--o{ T_REPORTSTATEMENT : ""
  AD_PINSTANCE ||--o{ T_SPOOL : ""
  AD_PINSTANCE ||--o{ T_TRANSACTION : ""
  AD_PINSTANCE ||--o{ T_TRIALBALANCE : ""
  AD_PRINTFORMAT ||--o{ AD_PINSTANCE : ""
  AD_PROCESS ||--o{ AD_PINSTANCE : ""
  AD_SESSION ||--o{ AD_PINSTANCE : ""
  AD_TABLE ||--o{ AD_PINSTANCE : ""
  AD_USER ||--o{ AD_PINSTANCE : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `NOTIFICATIONTYPE` | `B` | EMail+Notice |
| `NOTIFICATIONTYPE` | `E` | EMail |
| `NOTIFICATIONTYPE` | `N` | Notice |
| `NOTIFICATIONTYPE` | `X` | None |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **purged**
- change log: **unknown**
- evidence: 13 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| component | `org.adempiere.ui.zk` | read, update |
| routine | [AD_Column_Sync](../../../source/logic/ad_column_sync.md) | update |
| routine | [AD_Synchronize](../../../source/logic/ad_synchronize.md) | update |
| routine | [C_ORDER_DRILLDOWN](../../../source/logic/c_order_drilldown.md) | update |
| routine | [Cleanup](../../../source/logic/cleanup.md) | delete |
| routine | [DBA_Cleanup](../../../source/logic/dba_cleanup.md) | delete |
| routine | [DBA_Recompile](../../../source/logic/dba_recompile.md) | update |
| routine | [M_PRICELIST_CREATE](../../../source/logic/m_pricelist_create.md) | update |

## Schema history

59 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2026-03-26T12:59 | iD12 | `add_column` | ExternalTraceId | IDEMPIERE-6910 |
| 2026-03-26T12:59 | iD12 | `create_index` |  | IDEMPIERE-6910 |
| 2026-03-26T12:59 | iD12 | `create_index` |  | IDEMPIERE-6910 |
| 2026-03-26T12:59 | iD12 | `add_column` | ExternalTraceId | IDEMPIERE-6910 |
| 2024-09-04T15:33 | iD11 | `add_column` | JsonData | IDEMPIERE-6223 |
| 2024-09-04T15:33 | iD11 | `add_column` | JsonData | IDEMPIERE-6223 |
| 2023-09-11T18:44 | iD11 | `add_column` | Record_UU | IDEMPIERE-5567 |
| 2023-09-11T18:44 | iD11 | `add_column` | AD_Table_ID | IDEMPIERE-5567 |
| 2023-09-11T18:44 | iD11 | `add_column` | AD_Table_ID | IDEMPIERE-5567 |
| 2023-09-11T18:44 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-09-11T18:44 | iD11 | `add_column` | Record_UU | IDEMPIERE-5567 |
| 2023-09-11T18:44 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-11-11T11:43 | iD10 | `add_constraint` |  | IDEMPIERE-5371 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.ExternalTraceId` | unexplained |
| `mandatory_but_nullable` | `columns.IsRunAsJob.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_pinstance.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
