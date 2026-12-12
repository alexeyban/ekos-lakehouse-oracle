---
title: "AD_FIELDSUGGESTION"
order: 49
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.d277ce
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_FIELDSUGGESTION

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_FieldSuggestion`, access level 4 - System.

## Columns

23 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `acceptsuggestion` | Accept | character(1) |  |  |  | Accept suggested changes; default `NULL::bpchar` |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_field_id` | Field | numeric(10,0) | → [AD_FIELD](../../../source/data-model/ad/ad_field.md) | yes |  | Field on a database table |
| `ad_fieldsuggestion_id` | Field Suggestions | numeric(10,0) | PK | yes |  | Field Suggestions |
| `ad_fieldsuggestion_uu` | Field Suggestions UUID | character varying(36) |  | yes |  | Field Suggestions UUID |
| `ad_language` | Language | character varying(6) | → [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) | yes |  | Language for this entity |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `ad_userclient_id` | Tenant of User | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant of User |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes |  | User within the system - Internal or Business Partner Contact |
| `comparesuggestion` | Compare | character(1) |  |  |  | Compare suggested text with original text; default `NULL::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record; default `NULL::character varying` |
| `fieldsuggestiontarget` | Apply Suggestion To | character(1) |  | yes | `E` Element, `F` Field | Apply Suggestion To; default `'E'::bpchar` |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint; default `NULL::character varying` |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `isapproved` | Approved | character(1) |  | yes | `Y` yes, `N` no | Indicates if this document requires approval; default `'N'::bpchar` |
| `isupdatebaselanguage` | Update Base Language | character(1) |  | yes | `Y` yes, `N` no | Update Base Language; default `'Y'::bpchar` |
| `name` | Name | character varying(60) |  |  |  | Alphanumeric identifier of the entity; default `NULL::character varying` |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `rejectsuggestion` | Reject | character(1) |  |  |  | Reject suggested changes; default `NULL::bpchar` |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |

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

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `FIELDSUGGESTIONTARGET` | `E` | Element |
| `FIELDSUGGESTIONTARGET` | `F` | Field |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_fieldsuggestion.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
