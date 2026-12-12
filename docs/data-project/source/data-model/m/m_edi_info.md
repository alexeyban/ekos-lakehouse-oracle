---
title: "M_EDI_INFO"
order: 34
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.5f9497
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_EDI_INFO

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

10 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

required: yes (all 10 rows).

| column | type | key | notes |
|---|---|---|---|
| `m_edi_info_id` | numeric(10,0) | PK |  |
| `ad_client_id` | numeric(10,0) |  |  |
| `ad_org_id` | numeric(10,0) |  |  |
| `isactive` | character(1) |  | default `'Y'::bpchar` |
| `created` | timestamp without time zone |  | default `now()` |
| `createdby` | numeric(10,0) |  |  |
| `updated` | timestamp without time zone |  | default `now()` |
| `updatedby` | numeric(10,0) |  |  |
| `m_edi_id` | numeric(10,0) | → [M_EDI](../../../source/data-model/m/m_edi.md) |  |
| `info` | text |  |  |

## Check constraints

| name | expression |
|---|---|
| `m_edi_info.m_edi_info_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [M_EDI](../../../source/data-model/m/m_edi.md) | m_edi_info.m_edi_id → m_edi.m_edi_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  M_EDI ||--o{ M_EDI_INFO : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

2 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_edi_info.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
