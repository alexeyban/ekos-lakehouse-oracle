---
title: "AD_USERDEF_TAB"
order: 220
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.3f5da4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_USERDEF_TAB

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_UserDef_Tab`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_userdef_tab_id` | numeric(10,0) | PK | yes | User defined Tab |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_userdef_win_id` | numeric(10,0) |  | yes | User defined Window | [AD_USERDEF_WIN](../../../source/data-model/ad/ad_userdef_win.md) |  |  |
| `ad_tab_id` | numeric(10,0) |  | yes | Tab | [AD_TAB](../../../source/data-model/ad/ad_tab.md) |  |  |
| `ismultirowonly` | character(1) |  | yes | Multi Row Only |  |  |  |
| `name` | character varying(60) |  |  | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `isreadonly` | character(1) |  |  | Read Only |  |  |  |
| `issinglerow` | character(1) |  |  | Single Row Layout |  |  |  |
| `ad_userdef_tab_uu` | character varying(36) |  |  | AD_UserDef_Tab_UU |  |  |  |
| `readonlylogic` | character varying(2000) |  |  | Read Only Logic |  |  |  |
| `whereclause` | character varying(2000) |  |  | Sql WHERE |  |  |  |
| `orderbyclause` | character varying(2000) |  |  | Sql ORDER BY |  |  |  |
| `seqno` | numeric(10,0) |  |  | Sequence |  |  |  |
| `ad_process_id` | numeric(10,0) |  |  | Process | [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  |
| `displaylogic` | character varying(2000) |  |  | Display Logic |  |  |  |
| `islookuponlyselection` | character(1) |  |  | Lookup Only Selection Columns |  |  |  |
| `isallowadvancedlookup` | character(1) |  |  | Allow Advanced Lookup |  |  |  |
| `ishighvolume` | character(1) |  |  | High Volume |  |  |  |
| `deleteconfirmationlogic` | character varying(255) |  |  | Delete Confirmation Logic |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_userdef_tab.ad_userdef_tab_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_userdef_tab.ad_userdef_tab_ismultirowonly_check` | `ismultirowonly = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_userdef_tab.ad_userdef_tab_isreadonly_check` | `isreadonly = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_userdef_tab.ad_userdef_tab_issinglerow_check` | `issinglerow = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_userdef_tab.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_TAB](../../../source/data-model/ad/ad_tab.md) | ad_userdef_tab.ad_tab_id → ad_tab.ad_tab_id | NO ACTION |
| [AD_USERDEF_WIN](../../../source/data-model/ad/ad_userdef_win.md) | ad_userdef_tab.ad_userdef_win_id → ad_userdef_win.ad_userdef_win_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_USERDEF_FIELD](../../../source/data-model/ad/ad_userdef_field.md) | ad_userdef_field.ad_userdef_tab_id → ad_userdef_tab.ad_userdef_tab_id | NO ACTION |

```mermaid
erDiagram
  AD_PROCESS ||--o{ AD_USERDEF_TAB : ""
  AD_TAB ||--o{ AD_USERDEF_TAB : ""
  AD_USERDEF_TAB ||--o{ AD_USERDEF_FIELD : ""
  AD_USERDEF_WIN ||--o{ AD_USERDEF_TAB : ""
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

51 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-06-17T12:31 | iD10 | `add_column` | DeleteConfirmationLogic | IDEMPIERE-5319 |
| 2022-06-17T12:31 | iD10 | `add_column` | DeleteConfirmationLogic | IDEMPIERE-5319 |
| 2022-01-19T10:00 | i9 | `add_column` | IsHighVolume | IDEMPIERE-3044 |
| 2022-01-19T10:00 | i9 | `add_column` | IsHighVolume | IDEMPIERE-3044 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-10-05T17:00 | i8.2z | `create_index` |  | IDEMPIERE-4985 |
| 2021-10-05T17:00 | i8.2z | `create_index` |  | IDEMPIERE-4985 |
| 2020-09-11T15:00 | i7.1z | `add_column` | IsLookupOnlySelection | IDEMPIERE-3981 |
| 2020-09-11T15:00 | i7.1z | `add_column` | IsLookupOnlySelection | IDEMPIERE-3981 |
| 2020-09-11T15:00 | i7.1z | `add_column` | IsAllowAdvancedLookup | IDEMPIERE-3981 |

## Notes

<!-- ekos:manual id="table.ad_userdef_tab.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
