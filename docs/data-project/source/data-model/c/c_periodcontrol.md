---
title: "C_PERIODCONTROL"
order: 131
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.797aa5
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

The values the application's code names for 3 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `DOCBASETYPE` | `APC` | AP Credit Memo |
| `DOCBASETYPE` | `API` | AP Invoice |
| `DOCBASETYPE` | `APP` | AP Payment |
| `DOCBASETYPE` | `ARC` | AR Credit Memo |
| `DOCBASETYPE` | `ARF` | AR Pro Forma Invoice |
| `DOCBASETYPE` | `ARI` | AR Invoice |
| `DOCBASETYPE` | `ARR` | AR Receipt |
| `DOCBASETYPE` | `CMA` | Payment Allocation |
| `DOCBASETYPE` | `CMB` | Bank Statement |
| `DOCBASETYPE` | `CMC` | Cash Journal |
| `DOCBASETYPE` | `DOO` | Distribution Order |
| `DOCBASETYPE` | `FAA` | Fixed Assets Addition |
| `DOCBASETYPE` | `FAD` | Fixed Assets Disposal |
| `DOCBASETYPE` | `FDP` | Fixed Assets Depreciation |
| `DOCBASETYPE` | `GLD` | GL Document |
| `DOCBASETYPE` | `GLJ` | GL Journal |
| `DOCBASETYPE` | `HRP` | Payroll |
| `DOCBASETYPE` | `MCC` | Manufacturing Cost Collector |
| `DOCBASETYPE` | `MMI` | Material Physical Inventory |
| `DOCBASETYPE` | `MMM` | Material Movement |
| `DOCBASETYPE` | `MMP` | Material Production |
| `DOCBASETYPE` | `MMR` | Material Receipt |
| `DOCBASETYPE` | `MMS` | Material Delivery |
| `DOCBASETYPE` | `MOF` | Maintenance Order |
| `DOCBASETYPE` | `MOP` | Manufacturing Order |
| `DOCBASETYPE` | `MQO` | Quality Order |
| `DOCBASETYPE` | `MXI` | Match Invoice |
| `DOCBASETYPE` | `MXP` | Match PO |
| `DOCBASETYPE` | `PJI` | Project Issue |
| `DOCBASETYPE` | `POO` | Purchase Order |
| `DOCBASETYPE` | `POR` | Purchase Requisition |
| `DOCBASETYPE` | `SOO` | Sales Order |
| `PERIODACTION` | `C` | Close Period |
| `PERIODACTION` | `D` | Document Close Period |
| `PERIODACTION` | `N` | &lt;No Action&gt; |
| `PERIODACTION` | `O` | Open Period |
| `PERIODACTION` | `P` | Permanently Close Period |
| `PERIODSTATUS` | `C` | Closed |
| `PERIODSTATUS` | `D` | Document closed |
| `PERIODSTATUS` | `N` | Never opened |
| `PERIODSTATUS` | `O` | Open |
| `PERIODSTATUS` | `P` | Permanently closed |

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
