---
title: "C_RFQLINEQTY"
order: 158
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e4125e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_RFQLINEQTY

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_RfQLineQty`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_rfqlineqty_id` | numeric(10,0) | PK | yes | RfQ Line Quantity |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_rfqline_id` | numeric(10,0) |  | yes | RfQ Line | [C_RFQLINE](../../../source/data-model/c/c_rfqline.md) |  |  |
| `c_uom_id` | numeric(10,0) |  | yes | UOM | [C_UOM](../../../source/data-model/c/c_uom.md) |  |  |
| `qty` | numeric |  | yes | Quantity |  |  |  |
| `margin` | numeric |  |  | Margin % |  |  |  |
| `ispurchaseqty` | character(1) |  | yes | Purchase Quantity |  |  |  |
| `bestresponseamt` | numeric |  |  | Best Response Amount |  |  |  |
| `isofferqty` | character(1) |  | yes | Offer Quantity |  |  |  |
| `offeramt` | numeric |  |  | Offer Amount |  |  |  |
| `benchmarkprice` | numeric |  | yes | Benchmark Price |  |  |  |
| `isrfqqty` | character(1) |  | yes | RfQ Quantity |  |  |  |
| `c_rfqlineqty_uu` | character varying(36) |  |  | C_RfQLineQty_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| routine | `c_rfqresponseline_v` | read |  |  |
| routine | `c_rfqresponseline_vt` | read |  |  |
| routine | `c_rfqresponselineqty_v` | read |  |  |
| routine | `c_rfqresponselineqty_vt` | read |  |  |
| routine | `rv_c_rfqresponse` | read |  |  |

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

## Notes

<!-- ekos:manual id="table.c_rfqlineqty.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
