---
title: "AD_ATTACHMENT_ENTRY"
order: 12
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.70b736
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_ATTACHMENT_ENTRY

Area [AD](../../../source/data-model/ad/index.md) · class **unclassified** (proposed) · from DDL (postgres)

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_attachment_id` | NUMERIC(10,0) |  | yes |  |  |  |  |
| `seqno` | NUMERIC(10,0) |  | yes |  |  |  |  |
| `binarydata` | oid |  |  |  |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

_None._

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, insert, update, delete |  |  |
| routine | `trg_delete_ad_attachment_binary` | write |  |  |

## Schema history

2 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2025-06-05T07:00 | iD12 | `create_table` |  | IDEMPIERE-6570 |
| 2025-06-05T07:00 | iD12 | `create_table` |  | IDEMPIERE-6570 |

## Notes

<!-- ekos:manual id="table.ad_attachment_entry.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
