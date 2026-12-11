---
title: "C_RFQRESPONSE"
order: 159
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e7a0fd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_RFQRESPONSE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_RfQResponse`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_rfqresponse_id` | numeric(10,0) | PK | yes | RfQ Response |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_rfq_id` | numeric(10,0) |  | yes | RfQ | [C_RFQ](../../../source/data-model/c/c_rfq.md) |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `c_bpartner_id` | numeric(10,0) |  | yes | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `c_bpartner_location_id` | numeric(10,0) |  | yes | Partner Location | [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `c_currency_id` | numeric(10,0) |  | yes | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `dateinvited` | timestamp without time zone |  |  | Invited |  |  |  |
| `dateresponse` | timestamp without time zone |  |  | Response Date |  |  |  |
| `dateworkstart` | timestamp without time zone |  |  | Work Start |  |  |  |
| `deliverydays` | numeric(10,0) |  |  | Delivery Days |  |  |  |
| `dateworkcomplete` | timestamp without time zone |  |  | Work Complete |  |  |  |
| `price` | numeric |  | yes | Price |  |  |  |
| `isselfservice` | character(1) |  | yes | Self-Service |  |  |  |
| `iscomplete` | character(1) |  | yes | Complete |  |  |  |
| `isselectedwinner` | character(1) |  | yes | Selected Winner |  |  |  |
| `ranking` | numeric(10,0) |  |  | Ranking |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `c_order_id` | numeric(10,0) |  |  | Order | [C_ORDER](../../../source/data-model/c/c_order.md) |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `checkcomplete` | character(1) |  |  | Check Complete |  |  |  |
| `c_rfqresponse_uu` | character varying(36) |  |  | C_RfQResponse_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_rfqresponse.c_rfqresponse_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_rfqresponse.c_rfqresponse_iscomplete_check` | `iscomplete = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_rfqresponse.c_rfqresponse_isselectedwinner_check` | `isselectedwinner = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_rfqresponse.c_rfqresponse_isselfservice_check` | `isselfservice = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_rfqresponse.c_rfqresponse_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | c_rfqresponse.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_rfqresponse.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | c_rfqresponse.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_rfqresponse.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_rfqresponse.c_order_id → c_order.c_order_id | NO ACTION |
| [C_RFQ](../../../source/data-model/c/c_rfq.md) | c_rfqresponse.c_rfq_id → c_rfq.c_rfq_id | CASCADE |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_RFQRESPONSELINE](../../../source/data-model/c/c_rfqresponseline.md) | c_rfqresponseline.c_rfqresponse_id → c_rfqresponse.c_rfqresponse_id | CASCADE |

```mermaid
erDiagram
  AD_USER ||--o{ C_RFQRESPONSE : ""
  C_BPARTNER ||--o{ C_RFQRESPONSE : ""
  C_BPARTNER_LOCATION ||--o{ C_RFQRESPONSE : ""
  C_CURRENCY ||--o{ C_RFQRESPONSE : ""
  C_ORDER ||--o{ C_RFQRESPONSE : ""
  C_RFQ ||--o{ C_RFQRESPONSE : ""
  C_RFQRESPONSE ||--o{ C_RFQRESPONSELINE : ""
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
| routine | `c_rfqresponse_v` | read |  |  |
| routine | `c_rfqresponse_vt` | read |  |  |
| routine | `rv_c_rfq_unanswered` | read |  |  |
| routine | `rv_c_rfqresponse` | read |  |  |

## Schema history

28 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HELP | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.c_rfqresponse.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
