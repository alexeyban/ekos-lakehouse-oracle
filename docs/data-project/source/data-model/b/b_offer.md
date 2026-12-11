---
title: "B_OFFER"
order: 5
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.24f04d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# B_OFFER

Area [B](../../../source/data-model/b/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_B_Offer`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `b_offer_id` | numeric(10,0) | PK | yes | Offer |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `b_topic_id` | numeric(10,0) |  | yes | Topic | [B_TOPIC](../../../source/data-model/b/b_topic.md) |  |  |
| `ad_user_id` | numeric(10,0) |  | yes | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `iswillingtocommit` | character(1) |  | yes | Willing to commit |  |  |  |
| `b_sellerfunds_id` | numeric(10,0) |  | yes | Seller Funds | [B_SELLERFUNDS](../../../source/data-model/b/b_sellerfunds.md) |  |  |
| `textmsg` | character varying(2000) |  |  | Text Message |  |  |  |
| `privatenote` | character varying(2000) |  |  | Private Note |  |  |  |
| `b_offer_uu` | character varying(36) |  |  | B_Offer_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `b_offer.b_offer_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `b_offer.b_offer_iswillingtocommit_check` | `iswillingtocommit = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | b_offer.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [B_SELLER](../../../source/data-model/b/b_seller.md) | b_offer.ad_user_id → b_seller.ad_user_id | NO ACTION |
| [B_SELLERFUNDS](../../../source/data-model/b/b_sellerfunds.md) | b_offer.b_sellerfunds_id → b_sellerfunds.b_sellerfunds_id | NO ACTION |
| [B_TOPIC](../../../source/data-model/b/b_topic.md) | b_offer.b_topic_id → b_topic.b_topic_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_USER ||--o{ B_OFFER : ""
  B_SELLER ||--o{ B_OFFER : ""
  B_SELLERFUNDS ||--o{ B_OFFER : ""
  B_TOPIC ||--o{ B_OFFER : ""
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
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | TEXTMSG | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.b_offer.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
