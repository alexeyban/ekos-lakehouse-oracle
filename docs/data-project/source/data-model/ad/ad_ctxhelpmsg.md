---
title: "AD_CTXHELPMSG"
order: 35
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.0d9940
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_CTXHELPMSG

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_CtxHelpMsg`, access level 7 - System - Client - Org.

## Columns

12 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_ctxhelp_id` | Context Help | numeric(10,0) | → [AD_CTXHELP](../../../source/data-model/ad/ad_ctxhelp.md) | yes | Context Help |
| `ad_ctxhelpmsg_id` | Context Help Message | numeric(10,0) | PK | yes | Context Help Message |
| `ad_ctxhelpmsg_uu` | AD_CtxHelpMsg_UU | character varying(36) |  |  | AD_CtxHelpMsg_UU; default `NULL::character varying` |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `line` |  | numeric(10,0) |  |  |  |
| `msgtext` | Message Text | character varying(2000) |  | yes | Textual Informational, Menu or Error Message |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |

values is given for 1 of 12 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `ad_ctxhelpmsg.ad_ctxhelpmsg_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CTXHELP](../../../source/data-model/ad/ad_ctxhelp.md) | ad_ctxhelpmsg.ad_ctxhelp_id → ad_ctxhelp.ad_ctxhelp_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_CTXHELPMSG_TRL](../../../source/data-model/ad/ad_ctxhelpmsg_trl.md) | ad_ctxhelpmsg_trl.ad_ctxhelpmsg_id → ad_ctxhelpmsg.ad_ctxhelpmsg_id | CASCADE |
| [AD_CTXHELPSUGGESTION](../../../source/data-model/ad/ad_ctxhelpsuggestion.md) | ad_ctxhelpsuggestion.ad_ctxhelpmsg_id → ad_ctxhelpmsg.ad_ctxhelpmsg_id | NO ACTION |

```mermaid
erDiagram
  AD_CTXHELP ||--o{ AD_CTXHELPMSG : ""
  AD_CTXHELPMSG ||--o{ AD_CTXHELPMSG_TRL : ""
  AD_CTXHELPMSG ||--o{ AD_CTXHELPSUGGESTION : ""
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
| component | `org.adempiere.base.process` | read |  |  |

## Schema history

30 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-02-25T10:53 | iD10 | `create_index` |  | IDEMPIERE-1981 |
| 2022-02-25T10:53 | iD10 | `create_index` |  | IDEMPIERE-1981 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_CTXHELPMSG_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | MSGTEXT | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | MSGTEXT | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | MSGTEXT | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_ctxhelpmsg.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
