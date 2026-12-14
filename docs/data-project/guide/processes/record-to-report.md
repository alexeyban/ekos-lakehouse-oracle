---
title: "Record to report"
order: 6
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.3388b5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Record to report

Record to report: how one document leads to the next, from journal Batch (`gl_journalbatch`) to accounting Fact (`fact_acct`), step by step, and the marts that measure it. It covers journals posted to the general ledger.

**The chain:** Journal Batch (`gl_journalbatch`) → Journal (`gl_journal`) → Accounting Fact (`fact_acct`)

```mermaid
flowchart LR
  GL_JOURNALBATCH["Journal Batch"]
  GL_JOURNAL["Journal"]
  FACT_ACCT["Accounting Fact"]
  GL_JOURNALBATCH --> GL_JOURNAL
  GL_JOURNAL --> FACT_ACCT
```

## Steps

1. **Journal Batch** (`gl_journalbatch`): where the flow starts. Each one names its document type. Its status moves Drafted → In Progress → Completed → Closed. [More about it](../../guide/entities/gl_journalbatch.md).
2. **Journal** (`gl_journal`): created from the journal batch it refers to (`gl_journalbatch_id`). Each one names its accounting schema, currency type, document type, period and GL category. Its status moves Drafted → In Progress → Completed → Closed. [More about it](../../guide/entities/gl_journal.md).
3. **Accounting Fact** (`fact_acct`): follows the journal; no declared reference joins them (the application links them). Each one names its tenant, organization, table, accounting schema, currency and account element.

## Measured by

No gold mart reads these tables yet: describe one to measure this flow.
