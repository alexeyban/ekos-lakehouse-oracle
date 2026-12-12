---
title: "C_RFQLINEQTY"
order: 158
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.7f0c9d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_RFQLINEQTY

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_RfQLineQty`, access level 1 - Org.

## Columns

19 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_rfqlineqty_id` | RfQ Line Quantity | numeric(10,0) | PK | yes |  | Request for Quotation Line Quantity |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `c_rfqline_id` | RfQ Line | numeric(10,0) | → [C_RFQLINE](../../../source/data-model/c/c_rfqline.md) | yes |  | Request for Quotation Line |
| `c_uom_id` | UOM | numeric(10,0) | → [C_UOM](../../../source/data-model/c/c_uom.md) | yes |  | Unit of Measure |
| `qty` | Quantity | numeric |  | yes |  | Quantity; default `0` |
| `margin` | Margin % | numeric |  |  |  | Margin for a product as a percentage |
| `ispurchaseqty` | Purchase Quantity | character(1) |  | yes | `Y` yes, `N` no | This quantity is used in the Purchase Order to the Supplier; default `'N'::bpchar` |
| `bestresponseamt` | Best Response Amount | numeric |  |  |  | Best Response Amount; default `0` |
| `isofferqty` | Offer Quantity | character(1) |  | yes | `Y` yes, `N` no | This quantity is used in the Offer to the Customer; default `'N'::bpchar` |
| `offeramt` | Offer Amount | numeric |  |  |  | Amount of the Offer; default `0` |
| `benchmarkprice` | Benchmark Price | numeric |  | yes |  | Price to compare responses to; default `0` |
| `isrfqqty` | RfQ Quantity | character(1) |  | yes | `Y` yes, `N` no | The quantity is used when generating RfQ Responses; default `'Y'::bpchar` |
| `c_rfqlineqty_uu` | C_RfQLineQty_UU | character varying(36) |  |  |  | C_RfQLineQty_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `c_rfqlineqty.c_rfqlineqty_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_rfqlineqty.c_rfqlineqty_isofferqty_check` | `isofferqty = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_rfqlineqty.c_rfqlineqty_ispurchaseqty_check` | `ispurchaseqty = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_RFQLINE](../../../source/data-model/c/c_rfqline.md) | c_rfqlineqty.c_rfqline_id → c_rfqline.c_rfqline_id | CASCADE |
| [C_UOM](../../../source/data-model/c/c_uom.md) | c_rfqlineqty.c_uom_id → c_uom.c_uom_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_RFQRESPONSELINEQTY](../../../source/data-model/c/c_rfqresponselineqty.md) | c_rfqresponselineqty.c_rfqlineqty_id → c_rfqlineqty.c_rfqlineqty_id | CASCADE |

```mermaid
erDiagram
  C_RFQLINE ||--o{ C_RFQLINEQTY : ""
  C_RFQLINEQTY ||--o{ C_RFQRESPONSELINEQTY : ""
  C_UOM ||--o{ C_RFQLINEQTY : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

declared: read (all 6 rows).

| actor | name |
|---|---|
| component | `org.adempiere.base` |
| routine | `c_rfqresponseline_v` |
| routine | `c_rfqresponseline_vt` |
| routine | `c_rfqresponselineqty_v` |
| routine | `c_rfqresponselineqty_vt` |
| routine | `rv_c_rfqresponse` |

## Schema history

9 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_RFQLINEQTY_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_rfqlineqty.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
