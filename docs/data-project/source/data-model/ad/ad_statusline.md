---
title: "AD_STATUSLINE"
order: 170
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.b28218
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_STATUSLINE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_StatusLine`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_statusline_id` | numeric(10,0) | PK | yes | Status Line |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_statusline_uu` | character varying(36) |  |  | AD_StatusLine_UU |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_message_id` | numeric(10,0) |  | yes | Message | [AD_MESSAGE](../../../source/data-model/ad/ad_message.md) |  |  |
| `sqlstatement` | character varying(2000) |  | yes | SQL Expression/Statement |  |  |  |
| `ad_style_id` | numeric(10,0) |  |  | Style | [AD_STYLE](../../../source/data-model/ad/ad_style.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_statusline.ad_statusline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_statusline.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_statusline.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_MESSAGE](../../../source/data-model/ad/ad_message.md) | ad_statusline.ad_message_id → ad_message.ad_message_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_statusline.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_STYLE](../../../source/data-model/ad/ad_style.md) | ad_statusline.ad_style_id → ad_style.ad_style_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_statusline.createdby → ad_user.ad_user_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_STATUSLINEUSEDIN](../../../source/data-model/ad/ad_statuslineusedin.md) | ad_statuslineusedin.AD_StatusLine_ID → ad_statusline.ad_statusline_id |  |
| [AD_STATUSLINEUSEDIN](../../../source/data-model/ad/ad_statuslineusedin.md) | ad_statuslineusedin.ad_statusline_id → ad_statusline.ad_statusline_id | NO ACTION |
| [PA_DASHBOARDCONTENT](../../../source/data-model/pa/pa_dashboardcontent.md) | pa_dashboardcontent.ad_statusline_id → ad_statusline.ad_statusline_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_STATUSLINE : ""
  AD_ENTITYTYPE ||--o{ AD_STATUSLINE : ""
  AD_MESSAGE ||--o{ AD_STATUSLINE : ""
  AD_ORG ||--o{ AD_STATUSLINE : ""
  AD_STATUSLINE ||--o{ AD_STATUSLINEUSEDIN : ""
  AD_STATUSLINE ||--o{ PA_DASHBOARDCONTENT : ""
  AD_STYLE ||--o{ AD_STATUSLINE : ""
  AD_USER ||--o{ AD_STATUSLINE : ""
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

## Schema history

50 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-11-28T16:54 | iD12 | `add_column` | AD_Style_ID | IDEMPIERE-6321 |
| 2024-11-28T16:54 | iD12 | `add_column` | AD_Style_ID | IDEMPIERE-6321 |
| 2024-11-28T16:54 | iD12 | `add_constraint` |  | IDEMPIERE-6321 |
| 2024-11-28T16:54 | iD12 | `add_constraint` |  | IDEMPIERE-6321 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | SQLSTATEMENT | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ENTITYTYPE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_STATUSLINE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2014-01-12T21:52 | i2.0z | `modify_column` | EntityType | IDEMPIERE-1684 |
| 2014-01-12T21:52 | i2.0z | `modify_column` | EntityType | IDEMPIERE-1684 |
| 2014-01-12T15:25 | i2.0z | `add_constraint` |  | IDEMPIERE-1150 |
| 2014-01-12T15:25 | i2.0z | `add_column` | AD_StatusLine_UU | IDEMPIERE-1150 |
| 2014-01-12T15:25 | i2.0z | `add_column` | EntityType | IDEMPIERE-1150 |
| 2014-01-12T15:25 | i2.0z | `add_column` | IsActive | IDEMPIERE-1150 |
| 2014-01-12T15:25 | i2.0z | `add_constraint` |  | IDEMPIERE-1150 |

## Notes

<!-- ekos:manual id="table.ad_statusline.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
