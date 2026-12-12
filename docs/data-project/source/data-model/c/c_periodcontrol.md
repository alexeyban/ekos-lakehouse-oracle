---
title: "C_PERIODCONTROL"
order: 131
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.45917b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_PERIODCONTROL

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_PeriodControl`, access level 2 - Client.

## Columns

14 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_periodcontrol_id` | Period Control | numeric(10,0) | PK | yes |  | Period Control |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `c_period_id` | Period | numeric(10,0) | → [C_PERIOD](../../../source/data-model/c/c_period.md) | yes |  | Period of the Calendar |
| `docbasetype` | Document Base Type | character(3) |  | yes | `APC` AP Credit Memo, `API` AP Invoice, `APP` AP Payment, [29 more](#codes) | Logical type of document |
| `periodstatus` | Period Status | character(1) |  |  | `C` Closed, `D` Document closed, `N` Never opened, [2 more](#codes) | Current state of this period |
| `periodaction` | Period Action | character(1) |  | yes | `C` Close Period, `D` Document Close Period, `N` &lt;No Action&gt;, [2 more](#codes) | Action taken for this period |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `c_periodcontrol_uu` | C_PeriodControl_UU | character varying(36) |  |  |  | C_PeriodControl_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `c_periodcontrol.c_periodcontrol_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_PERIOD](../../../source/data-model/c/c_period.md) | c_periodcontrol.c_period_id → c_period.c_period_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_PERIOD ||--o{ C_PERIODCONTROL : ""
```

## Codes

The values the application's code names for 3 coded column(s), each with its label where one is recorded. No value is read from a row.

| column | value | meaning |
|---|---|---|
| `docbasetype` | `APC` | AP Credit Memo |
| `docbasetype` | `API` | AP Invoice |
| `docbasetype` | `APP` | AP Payment |
| `docbasetype` | `ARC` | AR Credit Memo |
| `docbasetype` | `ARF` | AR Pro Forma Invoice |
| `docbasetype` | `ARI` | AR Invoice |
| `docbasetype` | `ARR` | AR Receipt |
| `docbasetype` | `CMA` | Payment Allocation |
| `docbasetype` | `CMB` | Bank Statement |
| `docbasetype` | `CMC` | Cash Journal |
| `docbasetype` | `DOO` | Distribution Order |
| `docbasetype` | `FAA` | Fixed Assets Addition |
| `docbasetype` | `FAD` | Fixed Assets Disposal |
| `docbasetype` | `FDP` | Fixed Assets Depreciation |
| `docbasetype` | `GLD` | GL Document |
| `docbasetype` | `GLJ` | GL Journal |
| `docbasetype` | `HRP` | Payroll |
| `docbasetype` | `MCC` | Manufacturing Cost Collector |
| `docbasetype` | `MMI` | Material Physical Inventory |
| `docbasetype` | `MMM` | Material Movement |
| `docbasetype` | `MMP` | Material Production |
| `docbasetype` | `MMR` | Material Receipt |
| `docbasetype` | `MMS` | Material Delivery |
| `docbasetype` | `MOF` | Maintenance Order |
| `docbasetype` | `MOP` | Manufacturing Order |
| `docbasetype` | `MQO` | Quality Order |
| `docbasetype` | `MXI` | Match Invoice |
| `docbasetype` | `MXP` | Match PO |
| `docbasetype` | `PJI` | Project Issue |
| `docbasetype` | `POO` | Purchase Order |
| `docbasetype` | `POR` | Purchase Requisition |
| `docbasetype` | `SOO` | Sales Order |
| `periodaction` | `C` | Close Period |
| `periodaction` | `D` | Document Close Period |
| `periodaction` | `N` | &lt;No Action&gt; |
| `periodaction` | `O` | Open Period |
| `periodaction` | `P` | Permanently Close Period |
| `periodstatus` | `C` | Closed |
| `periodstatus` | `D` | Document closed |
| `periodstatus` | `N` | Never opened |
| `periodstatus` | `O` | Open |
| `periodstatus` | `P` | Permanently closed |

## How it changes

- updates: **po_only**
- deletes: **deleted_by_app**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base.process` | read, delete |  |  |
| component | `org.adempiere.base` | read |  |  |

## Schema history

7 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_PERIODCONTROL_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_periodcontrol.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
