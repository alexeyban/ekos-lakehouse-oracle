---
title: "C_RFQ"
order: 156
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.997de2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_RFQ

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_RfQ`, access level 1 - Org.

## Columns

38 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_rfq_id` | RfQ | numeric(10,0) | PK | yes |  | Request for Quotation |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `c_rfq_topic_id` | RfQ Topic | numeric(10,0) | → [C_RFQ_TOPIC](../../../source/data-model/c/c_rfq_topic.md) | yes |  | Topic for Request for Quotations |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) | yes |  | The Currency for this record |
| `dateresponse` | Response Date | timestamp without time zone |  | yes |  | Date of the Response |
| `isrfqresponseaccepted` | Responses Accepted | character(1) |  | yes | `Y` yes, `N` no | Are Responses to the Request for Quotation accepted; default `'Y'::bpchar` |
| `dateworkstart` | Work Start | timestamp without time zone |  |  |  | Date when work is (planned to be) started |
| `deliverydays` | Delivery Days | numeric(10,0) |  |  |  | Number of Days (planned) until Delivery; default `0` |
| `dateworkcomplete` | Work Complete | timestamp without time zone |  |  |  | Date when work is (planned to be) complete |
| `quotetype` | RfQ Type | character(1) |  | yes | `A` Quote All Lines, `S` Quote Selected Lines, `T` Quote Total only | Request for Quotation Type |
| `isquotetotalamt` | Quote Total Amt | character(1) |  | yes | `Y` yes, `N` no | The response can have just the total amount for the RfQ; default `'N'::bpchar` |
| `isquoteallqty` | Quote All Quantities | character(1) |  | yes | `Y` yes, `N` no | Suppliers are requested to provide responses for all quantities; default `'Y'::bpchar` |
| `isselfservice` | Self-Service | character(1) |  | yes | `Y` yes, `N` no | This is a Self-Service entry or this entry can be changed via Self-Service; default `'N'::bpchar` |
| `isinvitedvendorsonly` | Invited Vendors Only | character(1) |  | yes | `Y` yes, `N` no | Only invited vendors can respond to an RfQ; default `'N'::bpchar` |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner |
| `c_bpartner_location_id` | Partner Location | numeric(10,0) | → [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) |  |  | Identifies the (ship to) address for this Business Partner |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact |
| `salesrep_id` | Sales Representative | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) (code) | yes |  | Sales Representative or Company Agent |
| `margin` | Margin % | numeric |  |  |  | Margin for a product as a percentage |
| `createso` | Create SO | character(1) |  |  |  | Create SO |
| `createpo` | Create PO | character(1) |  |  |  | Create Purchase Order |
| `publishrfq` | Publish RfQ | character(1) |  |  |  | Publish RfQ |
| `c_order_id` | Order | numeric(10,0) | → [C_ORDER](../../../source/data-model/c/c_order.md) |  |  | Order |
| `copylines` | Copy Lines | character(1) |  |  |  | Copy Lines |
| `rankrfq` | Rank RfQ | character(1) |  |  |  | Rank RfQ |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `documentno` | Document No | character varying(30) |  | yes |  | Document sequence number of the document; default `'.'::character varying` |
| `c_rfq_uu` | C_RfQ_UU | character varying(36) |  |  |  | C_RfQ_UU; default `NULL::character varying` |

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

on delete: NO ACTION (all 6 rows).

| table | columns |
|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | c_rfq.ad_user_id → ad_user.ad_user_id |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_rfq.c_bpartner_id → c_bpartner.c_bpartner_id |
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | c_rfq.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_rfq.c_currency_id → c_currency.c_currency_id |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_rfq.c_order_id → c_order.c_order_id |
| [C_RFQ_TOPIC](../../../source/data-model/c/c_rfq_topic.md) | c_rfq.c_rfq_topic_id → c_rfq_topic.c_rfq_topic_id |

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

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `QUOTETYPE` | `A` | Quote All Lines |
| `QUOTETYPE` | `S` | Quote Selected Lines |
| `QUOTETYPE` | `T` | Quote Total only |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| routine | `c_rfqresponse_v` | read |
| routine | `c_rfqresponse_vt` | read |
| routine | `rv_c_rfq_unanswered` | read |
| routine | `rv_c_rfqresponse` | read |

## Schema history

35 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_rfq.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
