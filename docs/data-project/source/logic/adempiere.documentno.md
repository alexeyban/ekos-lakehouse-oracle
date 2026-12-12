---
title: "adempiere.documentno()"
order: 27
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.939ec1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# adempiere.documentno()

A plpgsql function of the source database: it reads 6 table(s) and writes none, returns `character varying`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `postgres://idempiere-db/adempiere/function/documentno(p_pp_mrp_id numeric)`
- language: plpgsql · fidelity: statements · statements recovered: 4
- arguments: `p_pp_mrp_id numeric`
- returns: `character varying`

**Reads:** [C_ORDER](../../source/data-model/c/c_order.md), [DD_ORDER](../../source/data-model/dd/dd_order.md), [M_FORECAST](../../source/data-model/m/m_forecast.md), [M_REQUISITION](../../source/data-model/m/m_requisition.md), [PP_MRP](../../source/data-model/pp/pp_mrp.md), [PP_ORDER](../../source/data-model/pp/pp_order.md)

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 10 | `if` | `p_PP_MRP_ID <= 0` |  |
| 11 | · `return` |  |  |
| 13 | `sql` |  | c_order, dd_order, m_forecast, m_requisition, pp_mrp, pp_order |
| 25 | `return` |  |  |

