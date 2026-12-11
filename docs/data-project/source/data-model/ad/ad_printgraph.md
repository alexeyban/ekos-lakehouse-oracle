---
title: "AD_PRINTGRAPH"
order: 120
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.38d33a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_PRINTGRAPH

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_PrintGraph`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_printgraph_id` | numeric(10,0) | PK | yes | Graph |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `graphtype` | character(1) |  | yes | Graph Type |  |  |  |
| `description_printformatitem_id` | numeric(10,0) |  | yes | Description Column | [AD_PRINTFORMATITEM](../../../source/data-model/ad/ad_printformatitem.md) |  |  |
| `data_printformatitem_id` | numeric(10,0) |  | yes | Data Column | [AD_PRINTFORMATITEM](../../../source/data-model/ad/ad_printformatitem.md) |  |  |
| `data1_printformatitem_id` | numeric(10,0) |  |  | Data Column 2 | [AD_PRINTFORMATITEM](../../../source/data-model/ad/ad_printformatitem.md) |  |  |
| `data2_printformatitem_id` | numeric(10,0) |  |  | Data Column 3 | [AD_PRINTFORMATITEM](../../../source/data-model/ad/ad_printformatitem.md) |  |  |
| `data3_printformatitem_id` | numeric(10,0) |  |  | Data Column 4 | [AD_PRINTFORMATITEM](../../../source/data-model/ad/ad_printformatitem.md) |  |  |
| `data4_printformatitem_id` | numeric(10,0) |  |  | Data Column 5 | [AD_PRINTFORMATITEM](../../../source/data-model/ad/ad_printformatitem.md) |  |  |
| `ad_printformat_id` | numeric(10,0) |  | yes | Print Format | [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) |  |  |
| `ad_printgraph_uu` | character varying(36) |  |  | AD_PrintGraph_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

27 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.ad_printgraph.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
