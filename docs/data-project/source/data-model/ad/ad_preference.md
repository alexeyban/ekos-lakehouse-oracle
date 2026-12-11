---
title: "AD_PREFERENCE"
order: 111
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.3de90f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_PREFERENCE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Preference`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_preference_id` | numeric(10,0) | PK | yes | Preference |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_window_id` | numeric(10,0) |  |  | Window | [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | `AD_ALLUSERS_V` |  |  |
| `attribute` | character varying(60) |  | yes | Attribute |  |  |  |
| `value` | character varying(60) |  | yes | Search Key |  |  |  |
| `ad_preference_uu` | character varying(36) |  |  | AD_Preference_UU |  |  |  |
| `ad_process_id` | numeric(10,0) |  |  | Process | [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  |
| `preferencefor` | character(1) |  | yes | Preference For |  |  |  |
| `ad_infowindow_id` | numeric(10,0) |  |  | Info Window | [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) |  |  |
| `ad_form_id` | numeric(10,0) |  |  | Special Form | [AD_FORM](../../../source/data-model/ad/ad_form.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_preference.ad_preference_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_preference.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_FORM](../../../source/data-model/ad/ad_form.md) | ad_preference.ad_form_id → ad_form.ad_form_id | NO ACTION |
| [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) | ad_preference.ad_infowindow_id → ad_infowindow.ad_infowindow_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_preference.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_preference.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_preference.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | ad_preference.ad_window_id → ad_window.ad_window_id | NO ACTION |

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

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_app**
- change log: **unknown**
- evidence: 3 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | update |  |  |
| component | `org.adempiere.ui.zk` | read, insert, delete |  |  |
| component | `org.adempiere.pipo.handlers` | read |  |  |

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

## Notes

<!-- ekos:manual id="table.ad_preference.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
