---
title: "Area FACT"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.5c5626
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Area FACT

3 table(s), 3 in scope.

```mermaid
erDiagram
  FACT_ACCT ||--o{ FACT_RECONCILIATION : ""
  FACT_ACCT_SUMMARY {
  }
```

| table | class | scope | rows | description |
|---|---|---|---|---|
| [FACT_ACCT](../../../source/data-model/fact/fact_acct.md) | business | in |  |  |
| [FACT_ACCT_SUMMARY](../../../source/data-model/fact/fact_acct_summary.md) | business | in |  |  |
| [FACT_RECONCILIATION](../../../source/data-model/fact/fact_reconciliation.md) | business | in |  |  |
