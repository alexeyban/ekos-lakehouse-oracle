---
title: "B_BID"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.d9f691
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# B_BID

Area [B](../../../source/data-model/b/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_B_Bid`, access level 3 - Client - Org.

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `b_bid_id` | Bid | numeric(10,0) | PK | yes |  | Bid for a Topic |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `b_topic_id` | Topic | numeric(10,0) | → [B_TOPIC](../../../source/data-model/b/b_topic.md) | yes |  | Auction Topic |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes |  | User within the system - Internal or Business Partner Contact |
| `iswillingtocommit` | Willing to commit | character(1) |  | yes | `Y` yes, `N` no | Willing to commit; default `'Y'::bpchar` |
| `b_buyerfunds_id` | Buyer Funds | numeric(10,0) | → [B_BUYERFUNDS](../../../source/data-model/b/b_buyerfunds.md) | yes |  | Buyer Funds for Bids on Topics |
| `textmsg` | Text Message | character varying(2000) |  |  |  | Text Message |
| `privatenote` | Private Note | character varying(2000) |  |  |  | Private Note - not visible to the other parties |
| `b_bid_uu` | B_Bid_UU | character varying(36) |  |  |  | B_Bid_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `b_bid.b_bid_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `b_bid.b_bid_iswillingtocommit_check` | `iswillingtocommit = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | b_bid.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [B_BUYER](../../../source/data-model/b/b_buyer.md) | b_bid.ad_user_id → b_buyer.ad_user_id | NO ACTION |
| [B_BUYERFUNDS](../../../source/data-model/b/b_buyerfunds.md) | b_bid.b_buyerfunds_id → b_buyerfunds.b_buyerfunds_id | NO ACTION |
| [B_TOPIC](../../../source/data-model/b/b_topic.md) | b_bid.b_topic_id → b_topic.b_topic_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_USER ||--o{ B_BID : ""
  B_BUYER ||--o{ B_BID : ""
  B_BUYERFUNDS ||--o{ B_BID : ""
  B_TOPIC ||--o{ B_BID : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

24 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | B_BID_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.b_bid.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
