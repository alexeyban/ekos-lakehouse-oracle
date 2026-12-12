---
title: "AD_PRINTGRAPH"
order: 120
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.d4261d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_PRINTGRAPH

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_PrintGraph`, access level 7 - System - Client - Org.

## Columns

19 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_printgraph_id` | Graph | numeric(10,0) | PK | yes |  | Graph included in Reports |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `graphtype` | Graph Type | character(1) |  | yes | `B` Bar Chart, `L` Line Chart, `P` Pie Chart | Type of graph to be painted |
| `description_printformatitem_id` | Description Column | numeric(10,0) | → [AD_PRINTFORMATITEM](../../../source/data-model/ad/ad_printformatitem.md) (code) | yes |  | Description Column for Pie/Line/Bar Charts |
| `data_printformatitem_id` | Data Column | numeric(10,0) | → [AD_PRINTFORMATITEM](../../../source/data-model/ad/ad_printformatitem.md) | yes |  | Data Column for Pie and Line Charts |
| `data1_printformatitem_id` | Data Column 2 | numeric(10,0) | → [AD_PRINTFORMATITEM](../../../source/data-model/ad/ad_printformatitem.md) (code) |  |  | Data Column for Line Charts |
| `data2_printformatitem_id` | Data Column 3 | numeric(10,0) | → [AD_PRINTFORMATITEM](../../../source/data-model/ad/ad_printformatitem.md) (code) |  |  | Data Column for Line Charts |
| `data3_printformatitem_id` | Data Column 4 | numeric(10,0) | → [AD_PRINTFORMATITEM](../../../source/data-model/ad/ad_printformatitem.md) (code) |  |  | Data Column for Line Charts |
| `data4_printformatitem_id` | Data Column 5 | numeric(10,0) | → [AD_PRINTFORMATITEM](../../../source/data-model/ad/ad_printformatitem.md) (code) |  |  | Data Column for Line Charts |
| `ad_printformat_id` | Print Format | numeric(10,0) | → [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | yes |  | Data Print Format |
| `ad_printgraph_uu` | AD_PrintGraph_UU | character varying(36) |  |  |  | AD_PrintGraph_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_printgraph.ad_printgraph_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | ad_printgraph.ad_printformat_id → ad_printformat.ad_printformat_id | NO ACTION |
| [AD_PRINTFORMATITEM](../../../source/data-model/ad/ad_printformatitem.md) | ad_printgraph.data_printformatitem_id → ad_printformatitem.ad_printformatitem_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_PRINTFORMATITEM](../../../source/data-model/ad/ad_printformatitem.md) | ad_printformatitem.ad_printgraph_id → ad_printgraph.ad_printgraph_id | NO ACTION |

```mermaid
erDiagram
  AD_PRINTFORMAT ||--o{ AD_PRINTGRAPH : ""
  AD_PRINTFORMATITEM ||--o{ AD_PRINTGRAPH : ""
  AD_PRINTGRAPH ||--o{ AD_PRINTFORMATITEM : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `GRAPHTYPE` | `B` | Bar Chart |
| `GRAPHTYPE` | `L` | Line Chart |
| `GRAPHTYPE` | `P` | Pie Chart |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

27 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_printgraph.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
