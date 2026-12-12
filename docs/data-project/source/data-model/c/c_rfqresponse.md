---
title: "C_RFQRESPONSE"
order: 159
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.dc1611
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_RFQRESPONSE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_RfQResponse`, access level 1 - Org.

## Columns

31 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_rfqresponse_id` | RfQ Response | numeric(10,0) | PK | yes |  | Request for Quotation Response from a potential Vendor |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `c_rfq_id` | RfQ | numeric(10,0) | → [C_RFQ](../../../source/data-model/c/c_rfq.md) | yes |  | Request for Quotation |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | yes |  | Identifies a Business Partner |
| `c_bpartner_location_id` | Partner Location | numeric(10,0) | → [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | yes |  | Identifies the (ship to) address for this Business Partner |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) | yes |  | The Currency for this record |
| `dateinvited` | Invited | timestamp without time zone |  |  |  | Date when (last) invitation was sent |
| `dateresponse` | Response Date | timestamp without time zone |  |  |  | Date of the Response |
| `dateworkstart` | Work Start | timestamp without time zone |  |  |  | Date when work is (planned to be) started |
| `deliverydays` | Delivery Days | numeric(10,0) |  |  |  | Number of Days (planned) until Delivery; default `0` |
| `dateworkcomplete` | Work Complete | timestamp without time zone |  |  |  | Date when work is (planned to be) complete |
| `price` | Price | numeric |  | yes |  | Price; default `0` |
| `isselfservice` | Self-Service | character(1) |  | yes | `Y` yes, `N` no | This is a Self-Service entry or this entry can be changed via Self-Service; default `'N'::bpchar` |
| `iscomplete` | Complete | character(1) |  | yes | `Y` yes, `N` no | It is complete; default `'N'::bpchar` |
| `isselectedwinner` | Selected Winner | character(1) |  | yes | `Y` yes, `N` no | The response is the selected winner; default `'N'::bpchar` |
| `ranking` | Ranking | numeric(10,0) |  |  |  | Relative Rank Number; default `0` |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `c_order_id` | Order | numeric(10,0) | → [C_ORDER](../../../source/data-model/c/c_order.md) |  |  | Order |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `checkcomplete` | Check Complete | character(1) |  |  |  | Check Complete |
| `c_rfqresponse_uu` | C_RfQResponse_UU | character varying(36) |  |  |  | C_RfQResponse_UU; default `NULL::character varying` |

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

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read |
| routine | `c_rfqresponse_v` | read |
| routine | `c_rfqresponse_vt` | read |
| routine | `rv_c_rfq_unanswered` | read |
| routine | `rv_c_rfqresponse` | read |

## Schema history

28 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | IDEMPIERE-3862 |

column is given for 1 of 15 rows only: 2020-08-04T01:00 i7.1z (HELP).

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_rfqresponse.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
