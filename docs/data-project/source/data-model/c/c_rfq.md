---
title: "C_RFQ"
order: 156
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.4e3807
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_RFQ

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_RfQ`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_rfq_id` | numeric(10,0) | PK | yes | RfQ |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `c_rfq_topic_id` | numeric(10,0) |  | yes | RfQ Topic | [C_RFQ_TOPIC](../../../source/data-model/c/c_rfq_topic.md) |  |  |
| `c_currency_id` | numeric(10,0) |  | yes | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `dateresponse` | timestamp without time zone |  | yes | Response Date |  |  |  |
| `isrfqresponseaccepted` | character(1) |  | yes | Responses Accepted |  |  |  |
| `dateworkstart` | timestamp without time zone |  |  | Work Start |  |  |  |
| `deliverydays` | numeric(10,0) |  |  | Delivery Days |  |  |  |
| `dateworkcomplete` | timestamp without time zone |  |  | Work Complete |  |  |  |
| `quotetype` | character(1) |  | yes | RfQ Type |  |  |  |
| `isquotetotalamt` | character(1) |  | yes | Quote Total Amt |  |  |  |
| `isquoteallqty` | character(1) |  | yes | Quote All Quantities |  |  |  |
| `isselfservice` | character(1) |  | yes | Self-Service |  |  |  |
| `isinvitedvendorsonly` | character(1) |  | yes | Invited Vendors Only |  |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `c_bpartner_location_id` | numeric(10,0) |  |  | Partner Location | [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `salesrep_id` | numeric(10,0) |  | yes | Sales Representative | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `margin` | numeric |  |  | Margin % |  |  |  |
| `createso` | character(1) |  |  | Create SO |  |  |  |
| `createpo` | character(1) |  |  | Create PO |  |  |  |
| `publishrfq` | character(1) |  |  | Publish RfQ |  |  |  |
| `c_order_id` | numeric(10,0) |  |  | Order | [C_ORDER](../../../source/data-model/c/c_order.md) |  |  |
| `copylines` | character(1) |  |  | Copy Lines |  |  |  |
| `rankrfq` | character(1) |  |  | Rank RfQ |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `documentno` | character varying(30) |  | yes | Document No |  |  |  |
| `c_rfq_uu` | character varying(36) |  |  | C_RfQ_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_rfq.c_rfq_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_rfq.c_rfq_isinvitedvendorsonly_check` | `isinvitedvendorsonly = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_rfq.c_rfq_isquoteallqty_check` | `isquoteallqty = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_rfq.c_rfq_isquotetotalamt_check` | `isquotetotalamt = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_rfq.c_rfq_isrfqresponseaccepted_check` | `isrfqresponseaccepted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_rfq.c_rfq_isselfservice_check` | `isselfservice = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_rfq.c_rfq_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | c_rfq.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_rfq.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | c_rfq.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_rfq.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_rfq.c_order_id → c_order.c_order_id | NO ACTION |
| [C_RFQ_TOPIC](../../../source/data-model/c/c_rfq_topic.md) | c_rfq.c_rfq_topic_id → c_rfq_topic.c_rfq_topic_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_RFQLINE](../../../source/data-model/c/c_rfqline.md) | c_rfqline.c_rfq_id → c_rfq.c_rfq_id | CASCADE |
| [C_RFQRESPONSE](../../../source/data-model/c/c_rfqresponse.md) | c_rfqresponse.c_rfq_id → c_rfq.c_rfq_id | CASCADE |

```mermaid
erDiagram
  AD_USER ||--o{ C_RFQ : ""
  C_BPARTNER ||--o{ C_RFQ : ""
  C_BPARTNER_LOCATION ||--o{ C_RFQ : ""
  C_CURRENCY ||--o{ C_RFQ : ""
  C_ORDER ||--o{ C_RFQ : ""
  C_RFQ ||--o{ C_RFQLINE : ""
  C_RFQ ||--o{ C_RFQRESPONSE : ""
  C_RFQ_TOPIC ||--o{ C_RFQ : ""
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
| routine | `c_rfqresponse_v` | read |  |  |
| routine | `c_rfqresponse_vt` | read |  |  |
| routine | `rv_c_rfq_unanswered` | read |  |  |
| routine | `rv_c_rfqresponse` | read |  |  |

## Schema history

35 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.c_rfq.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
