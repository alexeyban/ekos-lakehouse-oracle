---
title: "Fact_Acct_Balance_Update()"
order: 112
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 1.858319
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Fact_Acct_Balance_Update()

- defined in: `db/oracle/procedures/Fact_Acct_Balance_Update.sql`
- language: plsql · fidelity: statements · statements recovered: 8 · unrecovered: 0
- arguments: `p_DeleteFirst IN VARCHAR2 DEFAULT 'N'`

**Reads:** [FACT_ACCT](../../source/data-model/fact/fact_acct.md)

**Writes:** `FACT_ACCT_BALANCE`

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 21 | `if` | `(p_DeleteFirst = 'Y')` |  |  |
| 22 | · `sql` |  |  |  |
| 23 | · `perform` |  |  |  |
| 26 | · `sql` |  | fact_acct | fact_acct_balance |
| 65 | · `perform` |  |  |  |
| 70 | `sql` |  |  |  |
| 110 | `perform` |  |  |  |
| 113 | `sql` |  |  |  |

