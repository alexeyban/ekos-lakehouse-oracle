---
title: "AD_BROADCASTMESSAGE_TRL"
order: 20
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.b0d11e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_BROADCASTMESSAGE_TRL

Area [AD](../../../source/data-model/ad/index.md) · class **translation** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_broadcastmessage_id` | numeric(10,0) | PK | yes |  |  |  |  |
| `ad_broadcastmessage_trl_uu` | character varying(36) |  |  |  |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes |  |  |  |  |
| `ad_language` | character varying(6) | PK | yes |  |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes |  |  |  |  |
| `broadcastmessage` | text |  | yes |  |  |  |  |
| `created` | timestamp without time zone |  | yes |  |  |  |  |
| `createdby` | numeric(10,0) |  | yes |  |  |  |  |
| `isactive` | character(1) |  | yes |  |  |  |  |
| `istranslated` | character(1) |  | yes |  |  |  |  |
| `updated` | timestamp without time zone |  | yes |  |  |  |  |
| `updatedby` | numeric(10,0) |  | yes |  |  |  |  |
| `title` | character varying(60) |  |  |  |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_broadcastmessage_trl.ad_broadcastmessage_trl_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_broadcastmessage_trl.ad_broadcastmessage_trl_istranslated_check` | `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_BROADCASTMESSAGE](../../../source/data-model/ad/ad_broadcastmessage.md) | ad_broadcastmessage_trl.ad_broadcastmessage_id → ad_broadcastmessage.ad_broadcastmessage_id | CASCADE |
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_broadcastmessage_trl.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) | ad_broadcastmessage_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_broadcastmessage_trl.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_broadcastmessage_trl.createdby → ad_user.ad_user_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_BROADCASTMESSAGE ||--o{ AD_BROADCASTMESSAGE_TRL : ""
  AD_CLIENT ||--o{ AD_BROADCASTMESSAGE_TRL : ""
  AD_LANGUAGE ||--o{ AD_BROADCASTMESSAGE_TRL : ""
  AD_ORG ||--o{ AD_BROADCASTMESSAGE_TRL : ""
  AD_USER ||--o{ AD_BROADCASTMESSAGE_TRL : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Schema history

27 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-09-11T13:58 | iD11 | `add_column` | Tmp_BroadcastMessage_ToRename | IDEMPIERE-5852 |
| 2023-09-11T13:58 | iD11 | `drop_column` | BroadcastMessage | IDEMPIERE-5852 |
| 2023-09-11T13:58 | iD11 | `modify_column` | BroadcastMessage | IDEMPIERE-5852 |
| 2023-09-11T13:58 | iD11 | `rename_column` | Tmp_BroadcastMessage_ToRename | IDEMPIERE-5852 |
| 2022-01-12T16:30 | i9 | `add_column` | Title | IDEMPIERE-5152 |
| 2022-01-12T16:30 | i9 | `add_column` | Title | IDEMPIERE-5152 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_LANGUAGE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | BROADCASTMESSAGE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | BROADCASTMESSAGE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_BROADCASTMESSAGE_TRL_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | BROADCASTMESSAGE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2014-03-21T21:21 | i2.0z | `add_constraint` |  | IDEMPIERE-1216 |
| 2014-03-21T21:21 | i2.0z | `add_constraint` |  | IDEMPIERE-1216 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

## Notes

<!-- ekos:manual id="table.ad_broadcastmessage_trl.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
