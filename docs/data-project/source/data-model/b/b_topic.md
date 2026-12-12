---
title: "B_TOPIC"
order: 8
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.bfd2b9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# B_TOPIC

Area [B](../../../source/data-model/b/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_B_Topic`, access level 3 - Client - Org.

## Columns

22 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `b_topic_id` | Topic | numeric(10,0) | PK | yes |  | Auction Topic |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `documentno` | Document No | character varying(30) |  | yes |  | Document sequence number of the document |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `textmsg` | Text Message | character varying(2000) |  |  |  | Text Message |
| `topicstatus` | Topic Status | character(2) |  | yes |  | Topic Status |
| `topicaction` | Topic Action | character(2) |  | yes |  | Topic Action |
| `ispublished` | Published | character(1) |  | yes | `Y` yes, `N` no | The Topic is published and can be viewed; default `'Y'::bpchar` |
| `textdetails` | Details | text |  |  |  | Details |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `b_topictype_id` | Topic Type | numeric(10,0) | → [B_TOPICTYPE](../../../source/data-model/b/b_topictype.md) | yes |  | Auction Topic Type |
| `b_topiccategory_id` | Topic Category | numeric(10,0) | → [B_TOPICCATEGORY](../../../source/data-model/b/b_topiccategory.md) | yes |  | Auction Topic Category |
| `decisiondate` | Decision date | timestamp without time zone |  | yes |  | Decision date |
| `b_topic_uu` | B_Topic_UU | character varying(36) |  |  |  | B_Topic_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `b_topic.b_topic_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `b_topic.b_topic_ispublished_check` | `ispublished = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `b_topic.b_topic_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [B_TOPICCATEGORY](../../../source/data-model/b/b_topiccategory.md) | b_topic.b_topiccategory_id → b_topiccategory.b_topiccategory_id | NO ACTION |
| [B_TOPICTYPE](../../../source/data-model/b/b_topictype.md) | b_topic.b_topictype_id → b_topictype.b_topictype_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [B_BID](../../../source/data-model/b/b_bid.md) | b_bid.b_topic_id → b_topic.b_topic_id | NO ACTION |
| [B_BIDCOMMENT](../../../source/data-model/b/b_bidcomment.md) | b_bidcomment.b_topic_id → b_topic.b_topic_id | NO ACTION |
| [B_OFFER](../../../source/data-model/b/b_offer.md) | b_offer.b_topic_id → b_topic.b_topic_id | NO ACTION |

```mermaid
erDiagram
  B_TOPIC ||--o{ B_BID : ""
  B_TOPIC ||--o{ B_BIDCOMMENT : ""
  B_TOPIC ||--o{ B_OFFER : ""
  B_TOPICCATEGORY ||--o{ B_TOPIC : ""
  B_TOPICTYPE ||--o{ B_TOPIC : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

25 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | B_TOPIC_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DOCUMENTNO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DOCUMENTNO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.b_topic.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
