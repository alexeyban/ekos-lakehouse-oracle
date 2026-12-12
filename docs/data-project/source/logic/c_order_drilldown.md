---
title: "C_ORDER_DRILLDOWN()"
order: 101
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.1de787
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_ORDER_DRILLDOWN()

A plsql function of the source database: it writes 2 table(s). Below: where it is defined, the tables it uses and its statements in order.

- defined in: `db/oracle/procedures/C_Order_DrillDown.sql`
- language: plsql · fidelity: statements · statements recovered: 38
- arguments: `PInstance_ID IN NUMBER`
- also defined in `migration-historic/i1.0a-i1.0b/oracle/201211070846_IDEMPIERE-422.sql` (plsql)

**Writes:** [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md), `T_SPOOL`

## Statements

| line | statement | writes |
|---|---|---|
| 34 | `block` |  |
| 38 | · `assign` |  |
| 39 | · `loop` |  |
| 40 | · · `assign` |  |
| 41 | · · `if` |  |
| 42 | · · · `assign` |  |
| 43 | · · · `perform` |  |
| 45 | · · · `perform` |  |
| 48 | · `perform` |  |
| 50 | · `if` |  |
| 51 | · · `assign` |  |
| 55 | · `sql` |  |
| 59 | · `loop` |  |
| 61 | · · `sql` | t_spool |
| 66 | · · `block` |  |
| 73 | · · · `loop` |  |
| 74 | · · · · `sql` | t_spool |
| 83 | · · `block` |  |
| 90 | · · · `loop` |  |
| 91 | · · · · `sql` | t_spool |
| 96 | · · · · `block` |  |
| 103 | · · · · · `loop` |  |
| 104 | · · · · · · `sql` | t_spool |
| 112 | · · `block` |  |
| 122 | · · · `loop` |  |
| 124 | · · · · `sql` | t_spool |
| 129 | · · · · `block` |  |
| 136 | · · · · · `loop` |  |
| 137 | · · · · · · `sql` | t_spool |
| 149 | · `perform` |  |
| 150 | · `sql` | ad_pinstance |
| 156 | · `sql` |  |
| 157 | · `return` |  |
| 161 | · `assign` |  |
| 162 | · `perform` |  |
| 163 | · `sql` | ad_pinstance |
| 169 | · `sql` |  |
| 170 | · `return` |  |

condition is given for 2 of 38 rows only: 41 (`(p.ParameterName = 'C_Order_ID')`); 50 (`(C_Order_ID IS NULL)`).

