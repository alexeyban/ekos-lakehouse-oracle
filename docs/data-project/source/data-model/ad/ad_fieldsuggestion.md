---
title: "AD_FIELDSUGGESTION"
order: 49
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.788b2f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_FIELDSUGGESTION

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_FieldSuggestion`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `acceptsuggestion` | character(1) |  |  | Accept |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_field_id` | numeric(10,0) |  | yes | Field | [AD_FIELD](../../../source/data-model/ad/ad_field.md) |  |  |
| `ad_fieldsuggestion_id` | numeric(10,0) | PK | yes | Field Suggestions |  |  |  |
| `ad_fieldsuggestion_uu` | character varying(36) |  | yes | Field Suggestions UUID |  |  |  |
| `ad_language` | character varying(6) |  | yes | Language |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_userclient_id` | numeric(10,0) |  | yes | Tenant of User | `AD_ALLCLIENTS_V` |  |  |
| `ad_user_id` | numeric(10,0) |  | yes | User/Contact | `AD_ALLUSERS_V` |  |  |
| `comparesuggestion` | character(1) |  |  | Compare |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `fieldsuggestiontarget` | character(1) |  | yes | Apply Suggestion To |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `isapproved` | character(1) |  | yes | Approved |  |  |  |
| `isupdatebaselanguage` | character(1) |  | yes | Update Base Language |  |  |  |
| `name` | character varying(60) |  |  | Name |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `rejectsuggestion` | character(1) |  |  | Reject |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_fieldsuggestion.ad_fieldsuggestion_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_fieldsuggestion.ad_fieldsuggestion_isapproved_check` | `isapproved = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_fieldsuggestion.ad_fieldsuggestion_isupdatebaselanguage_check` | `isupdatebaselanguage = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_fieldsuggestion.ad_fieldsuggestion_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_fieldsuggestion.ad_userclient_id → ad_client.ad_client_id | NO ACTION |
| [AD_FIELD](../../../source/data-model/ad/ad_field.md) | ad_fieldsuggestion.ad_field_id → ad_field.ad_field_id | NO ACTION |
| [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) | ad_fieldsuggestion.ad_language → ad_language.ad_language | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_fieldsuggestion.ad_user_id → ad_user.ad_user_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_FIELDSUGGESTION : ""
  AD_FIELD ||--o{ AD_FIELDSUGGESTION : ""
  AD_LANGUAGE ||--o{ AD_FIELDSUGGESTION : ""
  AD_USER ||--o{ AD_FIELDSUGGESTION : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

27 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_LANGUAGE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HELP | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_FIELDSUGGESTION_UU | IDEMPIERE-3862 |
| 2019-06-17T12:20 | i6.2 | `modify_column` | AD_UserClient_ID | IDEMPIERE-3439 |
| 2019-06-17T12:20 | i6.2 | `add_constraint` |  | IDEMPIERE-3439 |
| 2019-06-17T12:20 | i6.2 | `modify_column` | AD_User_ID | IDEMPIERE-3439 |
| 2019-06-17T12:20 | i6.2 | `modify_column` | AD_User_ID | IDEMPIERE-3439 |
| 2019-06-17T12:20 | i6.2 | `add_constraint` |  | IDEMPIERE-3439 |
| 2019-06-17T12:20 | i6.2 | `add_constraint` |  | IDEMPIERE-3439 |
| 2019-06-17T12:20 | i6.2 | `modify_column` | AD_UserClient_ID | IDEMPIERE-3439 |
| 2019-06-17T12:20 | i6.2 | `add_constraint` |  | IDEMPIERE-3439 |
| 2017-07-28T18:28 | i4.1z | `drop_constraint` |  | IDEMPIERE-3438 |
| 2017-07-28T18:28 | i4.1z | `drop_constraint` |  | IDEMPIERE-3438 |

## Notes

<!-- ekos:manual id="table.ad_fieldsuggestion.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
