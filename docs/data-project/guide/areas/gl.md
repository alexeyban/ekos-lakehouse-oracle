---
title: "General ledger"
order: 5
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.afeed0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# General ledger

The general ledger area groups 2 core entities described in this guide; 11 other business table(s) of the area are in the reference.

## Core entities

- [Journal](../../guide/entities/gl_journal.md) — 36 column(s)
- [Journal Batch](../../guide/entities/gl_journalbatch.md) — 28 column(s)

```mermaid
flowchart LR
  GL_JOURNAL["Journal"]
  GL_JOURNALBATCH["Journal Batch"]
  GL_JOURNALBATCH --> GL_JOURNAL
```

An arrow points from a record to the records that refer to it.

## Other tables (tier 2 and 3)

The area's every table, with its columns and keys: [General ledger](../../source/data-model/gl/index.md).
