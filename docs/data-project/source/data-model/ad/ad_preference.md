---
title: "AD_PREFERENCE"
order: 111
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.b4bbac
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_PREFERENCE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Preference`, access level 7 - System - Client - Org.

## Columns

17 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_preference_id` | Preference | numeric(10,0) | PK | yes |  | Personal Value Preference |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `ad_window_id` | Window | numeric(10,0) | → [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  | Data entry or display window |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact |
| `attribute` | Attribute | character varying(60) |  | yes |  | Attribute |
| `value` | Search Key | character varying(60) |  | yes |  | Search key for the record in the format required - must be unique |
| `ad_preference_uu` | AD_Preference_UU | character varying(36) |  |  |  | AD_Preference_UU; default `NULL::character varying` |
| `ad_process_id` | Process | numeric(10,0) | → [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  | Process or Report; default `NULL::numeric` |
| `preferencefor` | Preference For | character(1) |  | yes | `I` Info Window, `P` Process, `W` Window, [1 more](#codes) | Type of preference, it can window, info window or parameter process; default `'W'::bpchar` |
| `ad_infowindow_id` | Info Window | numeric(10,0) | → [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) |  |  | Info and search/select Window; default `NULL::numeric` |
| `ad_form_id` | Special Form | numeric(10,0) | → [AD_FORM](../../../source/data-model/ad/ad_form.md) |  |  | Special Form; default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `ad_preference.ad_preference_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 7 rows).

| table | columns |
|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_preference.ad_client_id → ad_client.ad_client_id |
| [AD_FORM](../../../source/data-model/ad/ad_form.md) | ad_preference.ad_form_id → ad_form.ad_form_id |
| [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) | ad_preference.ad_infowindow_id → ad_infowindow.ad_infowindow_id |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_preference.ad_org_id → ad_org.ad_org_id |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_preference.ad_process_id → ad_process.ad_process_id |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_preference.ad_user_id → ad_user.ad_user_id |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | ad_preference.ad_window_id → ad_window.ad_window_id |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_PREFERENCE : ""
  AD_FORM ||--o{ AD_PREFERENCE : ""
  AD_INFOWINDOW ||--o{ AD_PREFERENCE : ""
  AD_ORG ||--o{ AD_PREFERENCE : ""
  AD_PROCESS ||--o{ AD_PREFERENCE : ""
  AD_USER ||--o{ AD_PREFERENCE : ""
  AD_WINDOW ||--o{ AD_PREFERENCE : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `PREFERENCEFOR` | `I` | Info Window |
| `PREFERENCEFOR` | `P` | Process |
| `PREFERENCEFOR` | `W` | Window |
| `PREFERENCEFOR` | `X` | Form |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_app**
- change log: **unknown**
- evidence: 3 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | update |
| component | `org.adempiere.ui.zk` | read, insert, delete |
| component | `org.adempiere.pipo.handlers` | read |

## Schema history

40 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-08-10T13:31 | iD11 | `add_constraint` |  | IDEMPIERE-5827 |
| 2023-08-10T13:31 | iD11 | `add_column` | AD_Form_ID | IDEMPIERE-5827 |
| 2023-08-10T13:31 | iD11 | `add_column` | AD_Form_ID | IDEMPIERE-5827 |
| 2023-08-10T13:31 | iD11 | `add_constraint` |  | IDEMPIERE-5827 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_preference.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
