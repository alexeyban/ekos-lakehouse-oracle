---
title: "AD_PINSTANCE"
order: 107
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.522324
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_PINSTANCE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_PInstance`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_pinstance_id` | numeric(10,0) | PK | yes | Process Instance |  |  |  |
| `ad_process_id` | numeric(10,0) |  | yes | Process | [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  |
| `record_id` | numeric(10,0) |  | yes | Record ID |  |  |  |
| `isprocessing` | character(1) |  | yes | Processing |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `result` | numeric(10,0) |  |  | Result |  |  |  |
| `errormsg` | character varying(2000) |  |  | Error Msg |  |  |  |
| `ad_client_id` | numeric(10,0) |  |  | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  |  | Organization |  |  |  |
| `createdby` | numeric(10,0) |  |  | Created By |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `isactive` | character(1) |  |  | Active |  |  |  |
| `ad_pinstance_uu` | character varying(36) |  |  | AD_PInstance_UU |  |  |  |
| `isrunasjob` | character(1) |  |  | Run as Job |  |  |  |
| `notificationtype` | character varying(2) |  |  | Notification Type |  |  |  |
| `name` | character varying(60) |  |  | Name |  |  |  |
| `reporttype` | character varying(5) |  |  | Report Type |  |  |  |
| `ad_printformat_id` | numeric(10,0) |  |  | Print Format | [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) |  |  |
| `issummary` | character(1) |  |  | Summary Level |  |  |  |
| `ad_language_id` | numeric(10,0) |  |  | Language ID | [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) |  |  |
| `ad_session_id` | numeric(10,0) |  |  | Session | [AD_SESSION](../../../source/data-model/ad/ad_session.md) |  |  |
| `ad_table_id` | numeric(10,0) |  |  | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `record_uu` | character varying(36) |  |  | Record UUID |  |  |  |
| `jsondata` | json |  |  | JSON Data |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_pinstance.ad_pinstance_isprocessing_check` | `isprocessing = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_pinstance.ad_pinstance_issummary_check` | `issummary = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) | ad_pinstance.ad_language_id → ad_language.ad_language_id | NO ACTION |
| [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | ad_pinstance.ad_printformat_id → ad_printformat.ad_printformat_id | NO ACTION |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_pinstance.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_SESSION](../../../source/data-model/ad/ad_session.md) | ad_pinstance.ad_session_id → ad_session.ad_session_id | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_pinstance.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_pinstance.ad_user_id → ad_user.ad_user_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| `AD_PINSTANCE_LOG` | ad_pinstance_log.ad_pinstance_id → ad_pinstance.ad_pinstance_id | CASCADE |
| [AD_PINSTANCE_PARA](../../../source/data-model/ad/ad_pinstance_para.md) | ad_pinstance_para.ad_pinstance_id → ad_pinstance.ad_pinstance_id | CASCADE |
| [AD_VERIFYMIGRATION](../../../source/data-model/ad/ad_verifymigration.md) | ad_verifymigration.ad_pinstance_id → ad_pinstance.ad_pinstance_id | CASCADE |
| `T_AGING` | t_aging.ad_pinstance_id → ad_pinstance.ad_pinstance_id | CASCADE |
| `T_INVENTORYVALUE` | t_inventoryvalue.ad_pinstance_id → ad_pinstance.ad_pinstance_id | CASCADE |
| `T_INVOICEGL` | t_invoicegl.ad_pinstance_id → ad_pinstance.ad_pinstance_id | CASCADE |
| `T_REPLENISH` | t_replenish.ad_pinstance_id → ad_pinstance.ad_pinstance_id | CASCADE |
| `T_REPORT` | t_report.ad_pinstance_id → ad_pinstance.ad_pinstance_id | CASCADE |
| `T_REPORTSTATEMENT` | t_reportstatement.ad_pinstance_id → ad_pinstance.ad_pinstance_id | CASCADE |
| `T_SPOOL` | t_spool.ad_pinstance_id → ad_pinstance.ad_pinstance_id | CASCADE |
| `T_TRANSACTION` | t_transaction.ad_pinstance_id → ad_pinstance.ad_pinstance_id | CASCADE |
| `T_TRIALBALANCE` | t_trialbalance.ad_pinstance_id → ad_pinstance.ad_pinstance_id | CASCADE |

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

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **purged**
- change log: **unknown**
- evidence: 13 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| component | `org.adempiere.ui.zk` | read, update |  |  |
| routine | [AD_Column_Sync](../../../source/logic/ad_column_sync.md) | update |  |  |
| routine | [AD_Synchronize](../../../source/logic/ad_synchronize.md) | update |  |  |
| routine | [C_ORDER_DRILLDOWN](../../../source/logic/c_order_drilldown.md) | update |  |  |
| routine | [Cleanup](../../../source/logic/cleanup.md) | delete |  |  |
| routine | [DBA_Cleanup](../../../source/logic/dba_cleanup.md) | delete |  |  |
| routine | [DBA_Recompile](../../../source/logic/dba_recompile.md) | update |  |  |
| routine | [M_PRICELIST_CREATE](../../../source/logic/m_pricelist_create.md) | update |  |  |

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

## Notes

<!-- ekos:manual id="table.ad_pinstance.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
