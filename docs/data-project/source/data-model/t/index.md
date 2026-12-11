---
title: "Area T"
order: 25
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.2340a2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Area T

23 table(s), 1 in scope.

```mermaid
erDiagram
  T_FACT_ACCT_HISTORY {
  }
```

| table | class | scope | rows | description |
|---|---|---|---|---|
| `T_1099EXTRACT` | transient | out |  |  |
| `T_AGING` | transient | out |  |  |
| `T_ALTER_COLUMN` | transient | out |  |  |
| `T_BANKREGISTER` | transient | out |  |  |
| `T_BOMLINE` | transient | out |  |  |
| `T_BOM_INDENTED` | transient | out |  |  |
| `T_CASHFLOW` | transient | out |  |  |
| `T_DISTRIBUTIONRUNDETAIL` | transient | out |  |  |
| [T_FACT_ACCT_HISTORY](../../../source/data-model/t/t_fact_acct_history.md) | unclassified | in |  |  |
| `T_INVENTORYVALUE` | transient | out |  |  |
| `T_INVOICEGL` | transient | out |  |  |
| `T_MOVECLIENT` | transient | out |  |  |
| `T_MRP_CRP` | transient | out |  |  |
| `T_RECONCILIATION` | transient | out |  |  |
| `T_REPLENISH` | transient | out |  |  |
| `T_REPORT` | transient | out |  |  |
| `T_REPORTSTATEMENT` | transient | out |  |  |
| `T_SELECTION` | transient | out |  |  |
| `T_SELECTION2` | transient | out |  |  |
| `T_SELECTION_INFOWINDOW` | transient | out |  |  |
| `T_SPOOL` | transient | out |  |  |
| `T_TRANSACTION` | transient | out |  |  |
| `T_TRIALBALANCE` | transient | out |  |  |
