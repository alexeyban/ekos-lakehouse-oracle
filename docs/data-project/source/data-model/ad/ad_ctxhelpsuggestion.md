---
title: "AD_CTXHELPSUGGESTION"
order: 37
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.fac79d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_CTXHELPSUGGESTION

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_CtxHelpSuggestion`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_ctxhelpsuggestion_id` | numeric(10,0) | PK | yes | Context Help Suggestion |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_ctxhelp_id` | numeric(10,0) |  | yes | Context Help | [AD_CTXHELP](../../../source/data-model/ad/ad_ctxhelp.md) |  |  |
| `ad_ctxhelpmsg_id` | numeric(10,0) |  | yes | Context Help Message | [AD_CTXHELPMSG](../../../source/data-model/ad/ad_ctxhelpmsg.md) |  |  |
| `ad_ctxhelpsuggestion_uu` | character varying(36) |  | yes | Context Help Suggestion UUID |  |  |  |
| `ad_language` | character varying(6) |  | yes | Language |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_userclient_id` | numeric(10,0) |  | yes | Tenant of User | `AD_ALLCLIENTS_V` |  |  |
| `ad_user_id` | numeric(10,0) |  | yes | User/Contact | `AD_ALLUSERS_V` |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `msgtext` | character varying(2000) |  | yes | Message Text |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `isapproved` | character(1) |  | yes | Approved |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `acceptsuggestion` | character(1) |  |  | Accept |  |  |  |
| `rejectsuggestion` | character(1) |  |  | Reject |  |  |  |
| `comparesuggestion` | character(1) |  |  | Compare |  |  |  |
| `issaveastenantcustomization` | character(1) |  | yes | Save As Tenant Customization |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_ctxhelpsuggestion.ad_ctxhelpsuggestion_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_ctxhelpsuggestion.ad_ctxhelpsuggestion_isapproved_check` | `isapproved = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_ctxhelpsuggestion.ad_ctxhelpsuggestion_issaveastenantcustomization_check` | `issaveastenantcustomization = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_ctxhelpsuggestion.ad_ctxhelpsuggestion_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_ctxhelpsuggestion.ad_userclient_id → ad_client.ad_client_id | NO ACTION |
| [AD_CTXHELP](../../../source/data-model/ad/ad_ctxhelp.md) | ad_ctxhelpsuggestion.ad_ctxhelp_id → ad_ctxhelp.ad_ctxhelp_id | NO ACTION |
| [AD_CTXHELPMSG](../../../source/data-model/ad/ad_ctxhelpmsg.md) | ad_ctxhelpsuggestion.ad_ctxhelpmsg_id → ad_ctxhelpmsg.ad_ctxhelpmsg_id | NO ACTION |
| [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) | ad_ctxhelpsuggestion.ad_language → ad_language.ad_language | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_ctxhelpsuggestion.ad_user_id → ad_user.ad_user_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_CTXHELPSUGGESTION : ""
  AD_CTXHELP ||--o{ AD_CTXHELPSUGGESTION : ""
  AD_CTXHELPMSG ||--o{ AD_CTXHELPSUGGESTION : ""
  AD_LANGUAGE ||--o{ AD_CTXHELPSUGGESTION : ""
  AD_USER ||--o{ AD_CTXHELPSUGGESTION : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

69 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_CTXHELPSUGGESTION_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | MSGTEXT | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_LANGUAGE | IDEMPIERE-3862 |
| 2019-06-17T12:20 | i6.2 | `add_constraint` |  | IDEMPIERE-3439 |
| 2019-06-17T12:20 | i6.2 | `modify_column` | AD_User_ID | IDEMPIERE-3439 |
| 2019-06-17T12:20 | i6.2 | `add_constraint` |  | IDEMPIERE-3439 |
| 2019-06-17T12:20 | i6.2 | `modify_column` | AD_UserClient_ID | IDEMPIERE-3439 |
| 2019-06-17T12:20 | i6.2 | `modify_column` | AD_User_ID | IDEMPIERE-3439 |
| 2019-06-17T12:20 | i6.2 | `add_constraint` |  | IDEMPIERE-3439 |
| 2019-06-17T12:20 | i6.2 | `modify_column` | AD_UserClient_ID | IDEMPIERE-3439 |
| 2019-06-17T12:20 | i6.2 | `add_constraint` |  | IDEMPIERE-3439 |
| 2017-07-28T18:28 | i4.1z | `drop_constraint` |  | IDEMPIERE-3438 |
| 2017-07-28T18:28 | i4.1z | `drop_constraint` |  | IDEMPIERE-3438 |
| 2017-07-28T18:28 | i4.1z | `drop_constraint` |  | IDEMPIERE-3438 |
| 2017-07-28T18:28 | i4.1z | `drop_constraint` |  | IDEMPIERE-3438 |

## Notes

<!-- ekos:manual id="table.ad_ctxhelpsuggestion.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
