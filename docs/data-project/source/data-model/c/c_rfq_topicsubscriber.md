---
title: "C_RFQ_TOPICSUBSCRIBER"
order: 163
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.515c30
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_RFQ_TOPICSUBSCRIBER

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_RfQ_TopicSubscriber`, access level 3 - Client - Org.

## Columns

15 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `c_rfq_topicsubscriber_id` | RfQ Subscriber | numeric(10,0) | PK | yes | Request for Quotation Topic Subscriber |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `c_rfq_topic_id` | RfQ Topic | numeric(10,0) | → [C_RFQ_TOPIC](../../../source/data-model/c/c_rfq_topic.md) | yes | Topic for Request for Quotations |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | yes | Identifies a Business Partner |
| `c_bpartner_location_id` | Partner Location | numeric(10,0) | → [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | yes | Identifies the (ship to) address for this Business Partner |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  | User within the system - Internal or Business Partner Contact |
| `subscribedate` | Subscribe Date | timestamp without time zone |  |  | Date the contact actively subscribed |
| `optoutdate` | Opt-out Date | timestamp without time zone |  |  | Date the contact opted out |
| `c_rfq_topicsubscriber_uu` | C_RfQ_TopicSubscriber_UU | character varying(36) |  |  | C_RfQ_TopicSubscriber_UU; default `NULL::character varying` |

values is given for 1 of 15 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `c_rfq_topicsubscriber.c_rfq_topicsubscriber_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | c_rfq_topicsubscriber.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_rfq_topicsubscriber.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | c_rfq_topicsubscriber.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [C_RFQ_TOPIC](../../../source/data-model/c/c_rfq_topic.md) | c_rfq_topicsubscriber.c_rfq_topic_id → c_rfq_topic.c_rfq_topic_id | CASCADE |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_RFQ_TOPICSUBSCRIBERONLY](../../../source/data-model/c/c_rfq_topicsubscriberonly.md) | c_rfq_topicsubscriberonly.c_rfq_topicsubscriber_id → c_rfq_topicsubscriber.c_rfq_topicsubscriber_id | CASCADE |

```mermaid
erDiagram
  AD_USER ||--o{ C_RFQ_TOPICSUBSCRIBER : ""
  C_BPARTNER ||--o{ C_RFQ_TOPICSUBSCRIBER : ""
  C_BPARTNER_LOCATION ||--o{ C_RFQ_TOPICSUBSCRIBER : ""
  C_RFQ_TOPIC ||--o{ C_RFQ_TOPICSUBSCRIBER : ""
  C_RFQ_TOPICSUBSCRIBER ||--o{ C_RFQ_TOPICSUBSCRIBERONLY : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

13 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_RFQ_TOPICSUBSCRIBER_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_rfq_topicsubscriber.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
