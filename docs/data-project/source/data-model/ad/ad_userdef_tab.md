---
title: "AD_USERDEF_TAB"
order: 220
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.5a8484
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_USERDEF_TAB

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_UserDef_Tab`, access level 6 - System - Client.

## Columns

27 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_userdef_tab_id` | User defined Tab | numeric(10,0) | PK | yes |  | User defined Tab |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `ad_userdef_win_id` | User defined Window | numeric(10,0) | → [AD_USERDEF_WIN](../../../source/data-model/ad/ad_userdef_win.md) | yes |  | User defined Window |
| `ad_tab_id` | Tab | numeric(10,0) | → [AD_TAB](../../../source/data-model/ad/ad_tab.md) | yes |  | Tab within a Window |
| `ismultirowonly` | Multi Row Only | character(1) |  | yes | `Y` yes, `N` no | This applies to Multi-Row view only; default `'N'::bpchar` |
| `name` | Name | character varying(60) |  |  |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `isreadonly` | Read Only | character(1) |  |  | `N` No, `Y` Yes | Field is read only |
| `issinglerow` | Single Row Layout | character(1) |  |  | `N` No, `Y` Yes | Default for toggle between Single- and Multi-Row (Grid) Layout |
| `ad_userdef_tab_uu` | AD_UserDef_Tab_UU | character varying(36) |  |  |  | AD_UserDef_Tab_UU; default `NULL::character varying` |
| `readonlylogic` | Read Only Logic | character varying(2000) |  |  |  | Logic to determine if field is read only (applies only when field is read-write); default `NULL::character varying` |
| `whereclause` | Sql WHERE | character varying(2000) |  |  |  | Fully qualified SQL WHERE clause; default `NULL::character varying` |
| `orderbyclause` | Sql ORDER BY | character varying(2000) |  |  |  | Fully qualified ORDER BY clause; default `NULL::character varying` |
| `seqno` | Sequence | numeric(10,0) |  |  |  | Method of ordering records; lowest number comes first; default `NULL::numeric` |
| `ad_process_id` | Process | numeric(10,0) | → [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  | Process or Report; default `NULL::numeric` |
| `displaylogic` | Display Logic | character varying(2000) |  |  |  | If the Field is displayed, the result determines if the field is actually displayed; default `NULL::character varying` |
| `islookuponlyselection` | Lookup Only Selection Columns | character(1) |  |  | `N` No, `Y` Yes | When defined to true Lookup panel will display only selection columns. Default to false.; default `NULL::bpchar` |
| `isallowadvancedlookup` | Allow Advanced Lookup | character(1) |  |  | `N` No, `Y` Yes | Allow Advanced Lookup; default `NULL::bpchar` |
| `ishighvolume` | High Volume | character(1) |  |  | `N` No, `Y` Yes | Use Search instead of Pick list; default `NULL::bpchar` |
| `deleteconfirmationlogic` | Delete Confirmation Logic | character varying(255) |  |  |  | Delete Confirmation Logic; default `NULL::character varying` |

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

## Codes

The values the application's code names for 5 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `ISALLOWADVANCEDLOOKUP` | `N` | No |
| `ISALLOWADVANCEDLOOKUP` | `Y` | Yes |
| `ISHIGHVOLUME` | `N` | No |
| `ISHIGHVOLUME` | `Y` | Yes |
| `ISLOOKUPONLYSELECTION` | `N` | No |
| `ISLOOKUPONLYSELECTION` | `Y` | Yes |
| `ISREADONLY` | `N` | No |
| `ISREADONLY` | `Y` | Yes |
| `ISSINGLEROW` | `N` | No |
| `ISSINGLEROW` | `Y` | Yes |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_userdef_tab.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
